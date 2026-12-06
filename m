Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796537552;
	b=Bg00hXu6IwO6NBzFuz6umOK4cs2rr30Tm8jZ2lvAQPw0DTHTkso5OUv+8aEYxgfoDDbD
	 LElCZmOPaInCNmWpK874ryxxgkR9UIreC9QwG7/gvVW1hUOmUgA/ZUEu/ObfOU44+Ww4j
	 VG7Ua4fzPWssnHSYUepIi6vLHNLjCuqLxFSXj6XBJ5eM5FMPxjgG4pRIDl9YUig++NKrV
	 KUhFHfqUM3OgJG7Jrid21BWyZo19P7LZ8Ow4jrPkfaVYEZcEbW0TfM6I5/ffZAR9ofdcK
	 SV8K0Njys35iMGJtEIc9iLp2Z4eW8hc+CAxFTFHr3m1RYiPNl8bIMVsdymoPSPE3kqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796537552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9tTRBBenin5F7o9L/BwltyB473b/RV2h9LgJjU6tEF4=;
	b=x0sYaxG5zZcsNXCo+UNwqW+728ol4UcsQmgYhlhmPNVN04aAPm5XAPk1nxg0e14Nrr8n
	 wJpt1IfHbUkEOEhcPRAOa5p19KSjdScqZddQMSWbMzzWTRe/mrpTihSA5TCU3GlWtMA8b
	 JM2qDL0K8RGOK1w6nyAnUaR41aEXyGtqp8t1Uc7wUG3MXAyjyiqHt4bX7GgULFs10up32
	 EAYIMe9pE2CdIKxBZKBKv7emP2iDXkH82bzDss45T+h5yXovvPiBP2laBMfbMtzGzcLfn
	 CQDA0PLaJvNKkUh9dYnnQbxV5m2DgRlhuAeoc/zylw2GRM+JOWXV6F9aie2RmnQYjDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bal9w8hI;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77E99606A31F
	for <printk@lists.linux.dev>; Sun,  6 Dec 2026 06:12:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77E99606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bal9w8hI
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso5135983eec.0
        for <printk@lists.linux.dev>; Sat, 05 Dec 2026 22:12:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796537551; x=1797142351; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9tTRBBenin5F7o9L/BwltyB473b/RV2h9LgJjU6tEF4=;
        b=Bal9w8hIAY02pQw0JhT6gM/6JomyFPAmJhQJDWYDTCGg0rZi3G0U1LuqghLB4aLFU3
         6+nOZE0ORX16qBRfCZtRYoAGYwJ8/oKT0iHP3Rl/5f2ZOC9+UpbUJBDhrmXi/894471b
         CWPMAmyeHiwUBoppgVm3VzAVBUZhk2GQmEubGOIf6RdSriFYmAD4+S7RqvOtMWmg6QyJ
         VKrZmaWaF6qU4xrvjP1pe58IzCDKiWHhx/bigETYP4pbGliVZ6Wp0/4NRBmZuQNiX6Ee
         dnpgAD8L5Eilm6crLSUZlWSYX8ntba/ATuuYgVEhrV2qeIUIDHP2fP/i2rZWnEgAMP0J
         TJ/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796537551; x=1797142351;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9tTRBBenin5F7o9L/BwltyB473b/RV2h9LgJjU6tEF4=;
        b=aKHTpPprui5OBvNDSb3Wline61F8vRtgq7dLh+XY1D+AS2N3688ptqMGqvWU8XQZti
         wsSEtzpPdDsxWIuxKR+Zmq9v8GdOQJIemK/bVffNeoIl/fzZUJi6b6JNO4pmXLqvahWc
         UNKiUcSCvm7UypkI3AuVV7y0CjYdohNB+pvKsIaArYvQB4rfN+dGDSvbGQihbPWMhrPz
         kaQPiTjGFYSJ5pbqLkG/T3fW+fL5ynE5TwXRe+11sQIvH9v439yXW+AKc0InvnEpHitK
         cFAxAOq62WBXNxX7NtmORoVHF8CCMv8oylufp+lfCJY9FTza03Ic//rHuEyQ2eS9UJIm
         9kRg==
X-Forwarded-Encrypted: i=1; AL+hErHW3+Pli4SlfUpOTThZBFut7diq7zaMn955exQzvHBBXDiRWv0LnHEECr4QjVH6yBtMoSnYQ40=@lists.linux.dev
X-Gm-Message-State: AB4q+uEMGTvqRwJsQvOilu1kNOdBQZ7H4vRo8vNwzp76MW4OoZm7TZZF
	jCcvudPX5wzVo9ckk9+HCnevVQfHL2qSAqWys5GYjsGeU/WN3Bixy28R
X-Gm-Gg: AZFdTZdYO0AHErPh/tqCoNUowNCMn6kpCMco/iMFx4rit1RFzs9TagUytNNzkeKZoaF
	fOMbXAG0gqbBtnJ2W7OlmVx4Mkfqdc/K21VbtwPuQZ5ZHZEsusduvOSikdqzh4knwW8HsacGlYw
	NJPBIsm2nbSPHhEzaa/bzb1UX94fEk9eOs3awtkkGuYPXVwB6vTIT//LgmohmGOdJW+ZwcS0bGU
	VDULhX5sCrmrqCQcoBQ3uF/1wr7aXsK1KV0Pak1bQDsU4yy+Onw9uh8tF7JNselU+YeA+E/ZCH0
	ltxlFMnvLbKwCYKUC+iWi3lbH5w439OScvuyzNwsDBXK8po791RYT681kMAVClVVMp1CQR5xbtz
	lWz7Fff2XOAqlLNIZ7GgpfhuwbfSUGiKuV1KZkk94JLWerY3hTzHRiQSc3l1MlPJtHjATBlooKT
	S7uHdB6a9xMG3n3CfBC3zMSqUqLK7o2YnhjwKSLN05dbnIiTbbS85F+fTj6PVYXX7s0X64EeR92
	wawh5jGOArR486x7rzjvGNvPaLVuTIkxZ8Ox6i6JBGSPm9SFv76Vz3bUEJzo9lx4/IgZKuLY1tp
	DuQwNt7UF3YiTTvqotltFrhAxLPuOtaURjn5saxIyCVHHyY+UA2q7KK4W8izO8GSv+rQc77O
X-Received: by 2002:a05:693c:8949:20b0:387:5b70:dd41 with SMTP id 5a478bee46e88-3875b70e1c7mr5269644eec.35.1796537551406;
        Sat, 05 Dec 2026 22:12:31 -0800 (PST)
Received: from jets-psd-laptop ([2401:4900:c33d:3614:c79c:1093:c8a0:fa21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm27268181eec.8.2026.12.05.22.12.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 22:12:30 -0800 (PST)
From: Preetam Sundar Das <daspreetam4@gmail.com>
To: pmladek@suse.com
Cc: rostedt@goodmis.org,
	andriy.shevchenko@linux.intel.com,
	linux@rasmusvillemoes.dk,
	senozhatsky@chromium.org,
	printk@lists.linux.dev,
	Preetam Sundar Das <daspreetam4@gmail.com>
Subject: [PATCH] lib: add KUnit tests for num_to_str()
Date: Sun,  6 Dec 2026 11:42:18 +0530
Message-ID: <20261206061218.114152-1-daspreetam4@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: printk@lists.linux.dev
List-Id: <printk.lists.linux.dev>
List-Post: <mailto:printk@lists.linux.dev>
List-Help: <mailto:printk+help@lists.linux.dev>
List-Subscribe: <mailto:printk+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:printk+unsubscribe@lists.linux.dev>
List-Owner: <mailto:printk+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add KUnit tests for num_to_str() to cover boundary conditions
in decimal conversion, width handling and buffer validation.

Test zero conversion without width padding.
Test space padding when the number is shorter than the
requested width.
Verify numbers are not truncated when their digit count
exceeds the requested width.
Test conversion of the maximum unsigned 64-bit value.
Verify conversion fails when the buffer is smaller than
the number of digits.
Verify conversion fails when the requested width exceeds
the buffer size.

Signed-off-by: Preetam Sundar Das <daspreetam4@gmail.com>
---
 lib/tests/printf_kunit.c | 38 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/lib/tests/printf_kunit.c b/lib/tests/printf_kunit.c
index 290d59b22c29..2713418d8a91 100644
--- a/lib/tests/printf_kunit.c
+++ b/lib/tests/printf_kunit.c
@@ -813,6 +813,43 @@ errptr(struct kunit *kunittest)
 #endif
 }
 
+static void test_num_to_str(struct kunit *kunittest)
+{
+	char buf[32];
+	int ret;
+
+	memset(buf, 0xa5, sizeof(buf));
+	ret = num_to_str(buf, sizeof(buf), 0, 0);
+	KUNIT_EXPECT_EQ(kunittest, ret, 1);
+	KUNIT_EXPECT_EQ(kunittest, memcmp(buf, "0", 1), 0);
+
+	memset(buf, 0xa5, sizeof(buf));
+	ret = num_to_str(buf, sizeof(buf), 7, 3);
+	KUNIT_EXPECT_EQ(kunittest, ret, 3);
+	KUNIT_EXPECT_EQ(kunittest, memcmp(buf, "  7", 3), 0);
+
+	memset(buf, 0xa5, sizeof(buf));
+	ret = num_to_str(buf, sizeof(buf), 12345, 3);
+	KUNIT_EXPECT_EQ(kunittest, ret, 5);
+	KUNIT_EXPECT_EQ(kunittest, memcmp(buf, "12345", 5), 0);
+
+	memset(buf, 0xa5, sizeof(buf));
+	ret = num_to_str(buf, sizeof(buf), ~0ULL, 0);
+	KUNIT_EXPECT_EQ(kunittest, ret, 20);
+	KUNIT_EXPECT_EQ(kunittest,
+			memcmp(buf, "18446744073709551615", 20), 0);
+
+	memset(buf, 0xa5, sizeof(buf));
+	ret = num_to_str(buf, 4, 12345, 0);
+	KUNIT_EXPECT_EQ(kunittest, ret, 0);
+	KUNIT_EXPECT_EQ(kunittest, buf[0], (char)0xa5);
+
+	memset(buf, 0xa5, sizeof(buf));
+	ret = num_to_str(buf, 4, 1, 5);
+	KUNIT_EXPECT_EQ(kunittest, ret, 0);
+	KUNIT_EXPECT_EQ(kunittest, buf[0], (char)0xa5);
+}
+
 static int printf_suite_init(struct kunit_suite *suite)
 {
 	total_tests = 0;
@@ -835,6 +872,7 @@ static void printf_suite_exit(struct kunit_suite *suite)
 static struct kunit_case printf_test_cases[] = {
 	KUNIT_CASE(test_basic),
 	KUNIT_CASE(test_number),
+	KUNIT_CASE(test_num_to_str),
 	KUNIT_CASE(test_string),
 	KUNIT_CASE(hash_pointer),
 	KUNIT_CASE(null_pointer),
-- 
2.53.0

