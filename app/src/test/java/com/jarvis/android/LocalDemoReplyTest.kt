package com.jarvis.android

import org.junit.Assert.assertEquals
import org.junit.Assert.assertTrue
import org.junit.Test

class LocalDemoReplyTest {
    @Test
    fun greetingGetsAssistantResponse() {
        assertTrue(localDemoReply("hello").contains("Hello"))
    }

    @Test
    fun unknownPromptExplainsDemoMode() {
        assertTrue(localDemoReply("tell me a story").contains("demo mode"))
    }

    @Test
    fun spreadsheetCsvUsesRealLineBreaks() {
        val csv = sampleSpreadsheetCsv()
        assertEquals(4, csv.lines().size)
        assertEquals("Item,Amount", csv.lines().first())
        assertTrue(csv.contains("Total,=SUM(B2:B3)"))
    }
}
