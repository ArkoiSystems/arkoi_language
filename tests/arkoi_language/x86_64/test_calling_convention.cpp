#include <variant>
#include <vector>

#include "gmock/gmock.h"
#include "gtest/gtest.h"

#include "arkoi_language/x86_64/calling_convention.hpp"

#include "support/print.hpp"

using testing::ElementsAre;
using namespace arkoi::x86_64;
using namespace arkoi;

static const auto& c_convention = CallingConvention::of(sem::CallingConvention::C);

static std::vector<ArgumentPlace> assign_all(const std::vector<sem::Type>& types) {
    std::vector<ArgumentPlace> assigned;
    assigned.reserve(types.size());

    ArgumentPlaces places(c_convention);
    for (const auto& type : types) {
        assigned.push_back(places.next(type));
    }

    return assigned;
}

TEST(ArgumentPlaces, CountsIntegersAndFloatsSeparately) {
    const std::vector<sem::Type> types{ sem::S32_TYPE, sem::F64_TYPE, sem::BOOL_TYPE, sem::F32_TYPE, sem::U64_TYPE };

    const auto assigned = assign_all(types);

    EXPECT_THAT(assigned,
                ElementsAre(Register::Base::DI,
                            Register::Base::XMM0,
                            Register::Base::SI,
                            Register::Base::XMM1,
                            Register::Base::D));
}

TEST(ArgumentPlaces, PassesTheSeventhIntegerOnTheStack) {
    std::vector<sem::Type> types(c_convention.integer_arguments.size() + 1, sem::S64_TYPE);
    types.emplace_back(sem::F64_TYPE);

    const auto assigned = assign_all(types);

    EXPECT_THAT(assigned,
                ElementsAre(Register::Base::DI,
                            Register::Base::SI,
                            Register::Base::D,
                            Register::Base::C,
                            Register::Base::R8,
                            Register::Base::R9,
                            StackOffset{ 0 },
                            Register::Base::XMM0));
}

TEST(ArgumentPlaces, PassesTheNinthFloatOnTheStack) {
    std::vector<sem::Type> types(c_convention.floating_arguments.size() + 1, sem::F64_TYPE);
    types.emplace_back(sem::S64_TYPE);

    const auto assigned = assign_all(types);

    EXPECT_THAT(assigned,
                ElementsAre(Register::Base::XMM0,
                            Register::Base::XMM1,
                            Register::Base::XMM2,
                            Register::Base::XMM3,
                            Register::Base::XMM4,
                            Register::Base::XMM5,
                            Register::Base::XMM6,
                            Register::Base::XMM7,
                            StackOffset{ 0 },
                            Register::Base::DI));
}

TEST(ArgumentPlaces, CountsTheBytesOnTheStack) {
    ArgumentPlaces places(c_convention);
    for (size_t index = 0; index < c_convention.integer_arguments.size(); index++) {
        EXPECT_TRUE(std::holds_alternative<Register::Base>(places.next(sem::S64_TYPE)));
    }
    EXPECT_EQ(places.stack_size(), 0);

    // Every argument uses 8 bytes, independent of its type.
    EXPECT_EQ(places.next(sem::BOOL_TYPE), ArgumentPlace(StackOffset{ 0 }));
    EXPECT_EQ(places.next(sem::S32_TYPE), ArgumentPlace(StackOffset{ 8 }));
    EXPECT_EQ(places.stack_size(), 16);
}

TEST(CallingConvention, ReturnsTheResultWithTheSizeOfItsType) {
    EXPECT_EQ(c_convention.result_register(sem::S32_TYPE), Register(Register::Base::A, Size::DWORD));
    EXPECT_EQ(c_convention.result_register(sem::BOOL_TYPE), Register(Register::Base::A, Size::BYTE));
    EXPECT_EQ(c_convention.result_register(sem::F32_TYPE), Register(Register::Base::XMM0, Size::DWORD));
}

//==============================================================================
// BSD 3-Clause License
//
// Copyright (c) 2025, Timo Behrend
//
// Redistribution and use in source and binary forms, with or without
// modification, are permitted provided that the following conditions are met:
//
// 1. Redistributions of source code must retain the above copyright notice, this
//    list of conditions and the following disclaimer.
//
// 2. Redistributions in binary form must reproduce the above copyright notice,
//    this list of conditions and the following disclaimer in the documentation
//    and/or other materials provided with the distribution.
//
// 3. Neither the name of the copyright holder nor the names of its
//    contributors may be used to endorse or promote products derived from
//    this software without specific prior written permission.
//
// THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
// AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
// IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE
// DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE
// FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL
// DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR
// SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER
// CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY,
// OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE
// OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
//==============================================================================
