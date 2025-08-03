/*
 * Filename      : WhereIsMyBusApplicationTests.java
 * Author        : Ananthu Sunil
 * Created By    : 2025-08-03
 * Last Modified : 2025-08-03
 * Description   : test cases main entry point
 */

package com.whereismybus;

import org.junit.jupiter.api.Test;
import org.springframework.boot.autoconfigure.EnableAutoConfiguration;
import org.springframework.boot.autoconfigure.jdbc.DataSourceAutoConfiguration;
import org.springframework.boot.test.context.SpringBootTest;

@SpringBootTest
@EnableAutoConfiguration(exclude = {DataSourceAutoConfiguration.class})
class WhereIsMyBusApplicationTests {

	@Test
	void contextLoads() {
	}

}
