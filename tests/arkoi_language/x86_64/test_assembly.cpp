#include <array>

#include "gtest/gtest.h"

#include "arkoi_language/x86_64/assembly.hpp"

using namespace arkoi::x86_64;

static constexpr std::array CONDITIONS{
    Condition::Equal,  Condition::NotEqual,   Condition::Greater,      Condition::GreaterEqual,
    Condition::Less,   Condition::LessEqual,  Condition::Above,        Condition::AboveEqual,
    Condition::Below,  Condition::BelowEqual, Condition::Overflow,     Condition::NoOverflow,
    Condition::Carry,  Condition::NoCarry,    Condition::Sign,         Condition::NoSign,
    Condition::Parity, Condition::NoParity,   Condition::OrderedEqual, Condition::UnorderedOrNotEqual,
};

TEST(InvertCondition, ReturnsAnotherConditionThatInvertsBack) {
    for (const auto condition : CONDITIONS) {
        EXPECT_NE(invert(condition), condition);
        EXPECT_EQ(invert(invert(condition)), condition);
    }
}
