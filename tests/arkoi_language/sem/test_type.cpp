#include <format>

#include "gtest/gtest.h"

#include "arkoi_language/sem/type.hpp"

using namespace arkoi;

TEST(Type, ComparesPointersByWhatTheyPointTo) {
    EXPECT_EQ(sem::Pointer(sem::U8_TYPE), sem::Pointer(sem::U8_TYPE));
    EXPECT_NE(sem::Pointer(sem::U8_TYPE), sem::Pointer(sem::S8_TYPE));
    EXPECT_NE(sem::Type(sem::Pointer(sem::U8_TYPE)), sem::Type(sem::U64_TYPE));
}

TEST(Type, NamesAPointerWithAnAsteriskBeforeWhatItPointsTo) {
    EXPECT_EQ(std::format("{}", sem::Type(sem::Pointer(sem::U8_TYPE))), "*u8");

    // Without the conversion to a type, the outer pointer would only copy the inner one
    EXPECT_EQ(std::format("{}", sem::Pointer(sem::Type(sem::Pointer(sem::U8_TYPE)))), "**u8");
}

TEST(Type, GivesAPointerTheSizeOfAnAddress) {
    EXPECT_EQ(sem::Type(sem::Pointer(sem::U8_TYPE)).size(), Size::QWORD);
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
