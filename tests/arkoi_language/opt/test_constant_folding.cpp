#include <cstdint>
#include <optional>
#include <variant>

#include "gtest/gtest.h"

#include "arkoi_language/il/cfg.hpp"
#include "arkoi_language/opt/constant_folding.hpp"

using namespace arkoi;

static il::Operand fold_cast(const il::Immediate& source, const sem::Type& to) {
    const il::Variable result("result", to);

    il::BasicBlock block("block");
    block.emplace_back<il::Cast>(result, source, source.type(), std::nullopt);

    opt::ConstantFolding pass;
    EXPECT_TRUE(pass.on_block(block));

    return std::get<il::Assign>(block.instructions().front()).value();
}

TEST(ConstantFolding, KeepsTheSignOfSignedTypes) {
    const il::Immediate source(int32_t{ -1 });

    EXPECT_EQ(fold_cast(source, sem::S8_TYPE), il::Operand(il::Immediate(int32_t{ -1 })));
    EXPECT_EQ(fold_cast(source, sem::S16_TYPE), il::Operand(il::Immediate(int32_t{ -1 })));
    EXPECT_EQ(fold_cast(source, sem::S32_TYPE), il::Operand(il::Immediate(int32_t{ -1 })));
    EXPECT_EQ(fold_cast(source, sem::S64_TYPE), il::Operand(il::Immediate(int64_t{ -1 })));
}

TEST(ConstantFolding, WrapsNegativeValuesOfUnsignedTypes) {
    const il::Immediate source(int32_t{ -1 });

    EXPECT_EQ(fold_cast(source, sem::U8_TYPE), il::Operand(il::Immediate(uint32_t{ UINT8_MAX })));
    EXPECT_EQ(fold_cast(source, sem::U16_TYPE), il::Operand(il::Immediate(uint32_t{ UINT16_MAX })));
    EXPECT_EQ(fold_cast(source, sem::U32_TYPE), il::Operand(il::Immediate(uint32_t{ UINT32_MAX })));
    EXPECT_EQ(fold_cast(source, sem::U64_TYPE), il::Operand(il::Immediate(uint64_t{ UINT64_MAX })));
}

TEST(ConstantFolding, TruncatesToTheTargetType) {
    const il::Immediate source(int32_t{ 456 });

    EXPECT_EQ(fold_cast(source, sem::U8_TYPE), il::Operand(il::Immediate(uint32_t{ 200 })));
    EXPECT_EQ(fold_cast(source, sem::S8_TYPE), il::Operand(il::Immediate(int32_t{ -56 })));
}
