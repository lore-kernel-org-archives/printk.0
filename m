Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636998;
	b=Fx2B625+nys4zLBt8SYulExVReENbqWhtkLDyF9B8IfURth7gx5DbsHqrKutiZKoXx/j
	 DwgSxrN3X1cyHolHfzr8q4fHy2DQQGVDnfnOlydu8qZDTR1844Z48lejKQnI5U/T+vVoL
	 ZKXrUWey7qbrcqm/4XEq4O9XovXKe8oTG/6ToVil1eazq/h/QuZEsw6vh9JGpq8fOu62N
	 LnB4nBZZg9J8IRVZuRx67cKrwcPKVRq27Pse4ty5Z9JVk2Fy8dyBdEqV1TOSLTK53UD5C
	 pWfU/A/84X0qxhIcbP7lsSUS3PnU1nAzP1UUBHWJnj+dOoKJPbEUL6+G4jnPevEZs9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Z4lYK28aB/komltj8Jdr2/SZA4Rs/HiunLXYMO7IaCs=;
	b=vnoz3XldWk/JlrGwleFpw4RQyYw8rMcl9hwPuU/8MN7te4EnwyKj5MDzh9gGgXC6/3fs
	 nh0A1ncCd1OcrpEpNtJbhXnZHYg4nchEKhGZzorilSmxbqU29CyQYO/Zvy8Z7wGpBBef6
	 MdYra7UsANWQp3++bgKYJkCh9s+NhWG152jYYMpTlcjaprhRI+JJPXpFiX3eerVUsIsZw
	 mrS9p8fFQ33CbNXfhgbGwguC200Z9qrMetgINBaMd3T3vsYf75d7P2kPuGdtVDMZRmNj8
	 n/wjlZyf6XhKkv6AmJOSetEE1L4QgPxfIGtyBozXGE84JQcUmpz7CJhflP3xaKObThA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=glFXsmrM;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA686606A335
	for <printk@lists.linux.dev>; Wed, 30 Dec 2026 13:23:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA686606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=glFXsmrM
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f71330bc20so61721695ad.0
        for <printk@lists.linux.dev>; Wed, 30 Dec 2026 05:23:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798636997; x=1799241797; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z4lYK28aB/komltj8Jdr2/SZA4Rs/HiunLXYMO7IaCs=;
        b=glFXsmrMz2J7KgJ0Me+WDppNl8hjVOvlUh9blIEm16GRKRQsVVKNUC9D6rFuuIZcpm
         fSDQPUlTsfF4y/eFVdHl86n1SFQAclWt+qweQMvcyDZOb7sOxeSYlAAi76vPWF9ghzPQ
         vqahY7MaRg/5H9c41+aAX4LSLQ3h9dsFnb3C5jD1OI0uElcNOflditb13pq8NinBfwfC
         hQ7t89XczGnpLkCpJKkZMNl3NOr+Yl5zRO7HDEEuvlUmexsVcJ4nG/UgY03o8fcsfC9B
         2suhbd8m+juiiEL0Vw6XZRjEggKF5547He3tU0RvSvekj6TK9w9rcwHswiKFAFg/gPPb
         FcEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798636997; x=1799241797;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z4lYK28aB/komltj8Jdr2/SZA4Rs/HiunLXYMO7IaCs=;
        b=srbKlVj1QUdGOxc7X4LLU1kZ/y85AabLxuCMeGPG2lqL+Vr2NgUCrOU0eifrpkI+B4
         Yy83LIExN6MbGWaUviAaQZRzCbRJnyxSxVSksmfjDYJM9/6W0I3fksjI9TgTDXAvA9y8
         /oy3yRUmtCJ7lY77X0UThhOLl7dhDH/qd8HsujO74F4i5dKJ7nwqZwCmPqQ9jBYhBO+X
         sXjM37YOo10jyKgQWZ9iJ3uuBDCMUN2nz16sV93ecker0ZBjsT+1lQEGqSUQv738nvfq
         VDzvMN4PTeLCFYIbIYLhFLkKLn2rx7CMyYdxODuKA7Ph3b2dCD/uhEy6XtL1MRyuOeNj
         jozQ==
X-Forwarded-Encrypted: i=1; AL+hErFTmy2V0VJ03HA3oVlpRXiNI1NVak9+1OPMw4gzWmGgxDKw25gXUBnq57B5VGbpj9dK4HEQ2k8=@lists.linux.dev
X-Gm-Message-State: AB4q+uEHBcyKw2RUww8L5RcCZsToIihAIDd17tvvDOyEZXXfacc7LPpk
	hi97FGH48J5yDb+bkkxrIIiTKyYe713Nkvf+3F2Iq+xjrezlT9OC4BeC
X-Gm-Gg: AZFdTZfnFAcDoWVJoWYDpIjrecMUxWazt212wZs3vEpiZrxoB3Jx82F7gXDcxFAt8Kv
	FdnrI6oSiSc3OMUsiuowvcunSaNjFxNz2pbqjo7okg5cTGXlNGJpfCz7mLsvHFG5nZqcsF69we3
	Uf7VWjsDD/eQLTPTf+HaRNFd521eZ8Ff02o8tTLglrATXP4UY34zrEWZLKVJ7YXxNeVurj3hn5Y
	buaToEJBIDdIh5tlTGGIsoLKGz2ikE6rMzYedv6/A/hl7KaG2SS4JIm+IDGLQAT96pzPyxFQICq
	XOGCHOBgZRR/0prEulDqD/X3nROK/4LamOWImQEk/MmZbtdkfp47ETDd/WhD85sA/6CXeZOQILC
	3QrhnyRwujMiOTAyQalS90l7zgFzJcrVuNrm+oehNVpxB4s3F0KmjXhEhe+fngk8m3/3gyWCmyJ
	10CngEutrQ2P2cgFojVvH/E1jq9HLvt1GlD0XGrIiXGmMPUka31VTR6vswoiLWOv1Cj70LZx2aD
	z0ggQXuw68BM+ALY2tModNkOwq3CRM2K0eX2JDnZcYz7LW6AOiGVdFwaZ3Y6brIgu4x+ZtMqaI4
	VTlR8cgsnQdTraKsoOd0tTD7qsmrNn8ScoubtaM9nqJehK1mp4nvpAtWw3LI0r45jtveWWKyd/x
	IexqQK4QIww==
X-Received: by 2002:a17:902:db05:b0:2f5:96ef:d4c with SMTP id d9443c01a7336-2f77239dbeamr239314115ad.56.1798636997026;
        Wed, 30 Dec 2026 05:23:17 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([123.124.147.27])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4ff7bfsm227092485ad.37.2026.12.30.05.23.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:23:16 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: Petr Mladek <pmladek@suse.com>,
	John Ogness <john.ogness@linutronix.de>,
	printk@lists.linux.dev
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>
Subject: [PATCH] printk: ringbuffer: annotate speculative reads in desc_read()
Date: Wed, 30 Dec 2026 21:23:10 +0800
Message-ID: <20261230132311.3226013-1-r772577952@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The lockless printk ringbuffer lets readers inspect a descriptor while
writers recycle ring slots concurrently.  After checking desc->state_var
and issuing smp_rmb(), desc_read() copies the descriptor fields and
associated info fields before re-checking state_var.

If a reader overlaps with a concurrent writer, desc_read() re-reads
state_var after smp_rmb(), sees the new descriptor ID, returns
desc_miss, and its callers discard the copied values.  The race is safe
by design, but the plain reads still trigger KCSAN data-race reports.

Annotate the reads of desc->text_blk_lpos, info->seq, and
info->caller_id in desc_read() with data_race().  Keep the writer-side
stores unmarked so KCSAN can still detect unintended writer-vs-writer
races.

Fixes: b6cf8b3f3312 ("printk: add lockless ringbuffer")
Signed-off-by: Jiaming Zhang <r772577952@gmail.com>
---
This patch fixes "KCSAN: data-race in data_alloc / desc_read", which
was found by our modified syzkaller. The reproducer, kernel console
output, and kernel config file are available at Google Drive:
https://drive.google.com/drive/folders/15nNSmFPHwIJvzDMO74GWF-oQJjx4ghcH?usp=sharing

 kernel/printk/printk_ringbuffer.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/kernel/printk/printk_ringbuffer.c b/kernel/printk/printk_ringbuffer.c
index 46a79ec0940a..8f109b7b271a 100644
--- a/kernel/printk/printk_ringbuffer.c
+++ b/kernel/printk/printk_ringbuffer.c
@@ -492,13 +492,13 @@ static enum desc_state desc_read(struct prb_desc_ring *desc_ring,
 	 * cannot be used because of the atomic_t @state_var field.
 	 */
 	if (desc_out) {
-		memcpy(&desc_out->text_blk_lpos, &desc->text_blk_lpos,
-		       sizeof(desc_out->text_blk_lpos)); /* LMM(desc_read:C) */
+		data_race(memcpy(&desc_out->text_blk_lpos, &desc->text_blk_lpos,
+				 sizeof(desc_out->text_blk_lpos))); /* LMM(desc_read:C) */
 	}
 	if (seq_out)
-		*seq_out = info->seq; /* also part of desc_read:C */
+		*seq_out = data_race(info->seq); /* also part of desc_read:C */
 	if (caller_id_out)
-		*caller_id_out = info->caller_id; /* also part of desc_read:C */
+		*caller_id_out = data_race(info->caller_id); /* also part of desc_read:C */
 
 	/*
 	 * 1. Guarantee the descriptor content is loaded before re-checking

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.43.0
