Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798703431;
	b=tdOSajZIVqOtTeGslmsDH5GbhJMM+OocckxV8JSmQLCzgwla54JuQ6NFGFUHD0Hr8Sum
	 I6vTQe1Wk12ZDaVMLSt6OGYaAGL+/HV9r4HSRlY09pp9vLYTWsH4eOI2oMH0XIVJkSSHA
	 L5T666mi2o6dPvyzFJZ6LIROWikbBsTlaYn0Ps8IxL2hDTmh5ntDg0GQmQyOkfnd4LfkK
	 at9Bj7UC8JV7K5czfUNqiXFt035FD732R04zP0UYU0arQUxXwhXl7roMuU69tucZQ+Bv5
	 Fp3NlcrHbslX4VSx3+WZtOOi/jagDSBt3GnW0+oA/3JwvhkGLwPz8RAbLuY2qDISruQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798703431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L9cJ4LK8m/Pd89aPsLs2jGv6gYqaEXTIV6ZOiVPTJww=;
	b=qUV0z74FzL+Zx7J1q0AFJK3iK6a4jCjCiA4/ew7yBN+6Bi3cnSelate8YnKA1KMUu9bO
	 Jm83fHFlIlsLhZ7xwgz6Qy6Jq+Nx9vYiif941zNyFcLRqs8UD0+WYJM0hkRKP+0uBUyjk
	 fxl4mla/iFMoQTUVPmb7x8r8IP8Ae/ukHn0xLnUVdYO4HCqpILlrf9fpnWVIi6ccHJFj+
	 y/ePLXFSN4boiV4xAqwHEnTpI3BWMV7w6pRw+HaR0e5q5Md51puj0W1srU2P8ZohW4tb4
	 bxlSsvhCc/TFlJajrzaYsm+FQggDiTsuI98AvMqBCrC/HmjUZDZSo6EzmguIEisg6hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pLgdyzZ2;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C0DF606A698
	for <printk@lists.linux.dev>; Thu, 31 Dec 2026 07:50:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C0DF606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pLgdyzZ2
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3bba3afdf60so4147679a91.0
        for <printk@lists.linux.dev>; Wed, 30 Dec 2026 23:50:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798703429; x=1799308229; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L9cJ4LK8m/Pd89aPsLs2jGv6gYqaEXTIV6ZOiVPTJww=;
        b=pLgdyzZ2efPN1cFOwyOuM8RrwCTUkiACOR4KX2WdTpZ3auQ3qkVTvKSMDl6vHme0h2
         Rfgdh7zKKQnYTwlmpkHvElDEiv3L06YR6PsijX4EWq44CDWH+9XtgAlhM6HZU4nSRqFZ
         sT6x1CZZoak4kUvBg5Kt49imo7pTNksvRi0wHY6w6bwuNUMuq7F58WlM5/35goc00eK/
         xhpEdriLegyaBDn+SaLEM8bn8rpJAmdy8TLGsSRExYPzPlxEaqFGHNGZFN/bLsjxu/XY
         6Yp2P6+Sm9/n6Q2IVVygAV1FIXayDiJtWBtkl14OCjvO/T55BdnjCWyueD3M8kXboNjs
         Klsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798703429; x=1799308229;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L9cJ4LK8m/Pd89aPsLs2jGv6gYqaEXTIV6ZOiVPTJww=;
        b=V1qiTAddM44H8r8JUyqfFqPT4w73Vy7k3c5wK2obasat8qykv87TJjk8z96UwX1QYy
         JgZDFlhs0DErK07cCXtB8m1Q2PwuIFXFZI2/DXkWKRSPORitv44uk+yRU7T1ya+GK5mD
         8zs02T8kCv822kUI+yvcUochge+VptM2fgYtkpSs7w+gkMxjzVbuQOPIg6QTt1d+xGjR
         qFnyrnoh7PGam+XPitQ7w/SGJp7Puz0fRMYaFkIrDl+iY/YXYodB2Faa6Oqj2R+DwjCg
         +FjPHjClsy6l3uuPPuNDD09DQd4O2LOyyBcBwH8JRsMkuPNXoBxtvySEq+wuyaFVA/aD
         /RVw==
X-Forwarded-Encrypted: i=1; AL+hErFB8ASmWXuwlHUb5nlV7CLKhv/xq/loTWDrRMNJ+IhChfxxOt7YAIKS0d9YWiJHQ725Oz5L+h8=@lists.linux.dev
X-Gm-Message-State: AB4q+uFE+kq+gtl//oOYR+80Seyc/s6iohuW6glwx8hrjhK2hoj5P/d9
	rrw5S/maIxmxl/cN9fXld06PYuvpqX37NWQUhJc78z+0r9DLcfJCXnwo
X-Gm-Gg: AZFdTZclvn7eAPwWg4o0ZHE4C5tnR30jKro0+Y72thWmSmIO+3fdmJhJg8/+muLXx53
	K1qvDHauvfZtZHlcs7xJ3XQpa7FUS6O272cLyXASYe1WcavcEfyxzHeKsYs4dOyiopY57CkrLh5
	Hdm0HbszAlk+be2ajitO0jAc+2Xcc5vxiWUNKtZVfSiVcrcdzl5Hyby3XwNyN6vm9zEcBciVS7z
	UIl21jl2rWsZU4cHIKha6sXftKHhqvncKGCCZcTrpy396mpud0fJwDYvm8IQZV7WYG+yl00j4RV
	+32e7rbl5HMXCtNtuZs7EcOf5Impr7Stf3OhAj3p4lnXUFfE+bG20K5sT/NmYOpgvdtHh2BJKuf
	6n9MeF27yZ1ksH9kz0T00dAGQDiL0BQPhAXiZozG3h58OdQ+MKaMJZC94h2bFeagS4TU93Kdte5
	sCGodaD01ZSjNlkzXtAV+Cwkl1YlcMfWujCu5R5+ioeRdVmU8a9K6WXorppHH59/K9DbcXwFiGG
	Y5IzzFwUchxwfQc/xgZpVl8nc+2wS38cG/GrH2eJguTLtco4qGZ1JMqUV6Hfplzg8Yw56wTW+d9
	bptitpM/izc8nCb0l8b+CeqrRw7zLfKE2A08rT0Rff0ii503tE4qMvEwrLywFjd5
X-Received: by 2002:a17:90b:1dcd:b0:3b9:6a50:d4c9 with SMTP id 98e67ed59e1d1-3bbbb4c6d7amr21164102a91.47.1798703429307;
        Wed, 30 Dec 2026 23:50:29 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([123.124.147.27])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7a433861sm58191804a91.17.2026.12.30.23.50.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:50:29 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: Petr Mladek <pmladek@suse.com>,
	John Ogness <john.ogness@linutronix.de>,
	printk@lists.linux.dev
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>
Subject: [PATCH v2 2/2] printk: ringbuffer: annotate speculative reads in desc_read()
Date: Thu, 31 Dec 2026 15:50:19 +0800
Message-ID: <20261231075019.3311510-2-r772577952@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231075019.3311510-1-r772577952@gmail.com>
References: <20261231075019.3311510-1-r772577952@gmail.com>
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
and issuing smp_rmb(), desc_read() copies desc->text_blk_lpos,
info->seq, and info->caller_id before re-checking state_var.

With desc_committed descriptors rejected whenever desc_out is not NULL,
desc->text_blk_lpos is only copied for finalized or reusable
descriptors, and prb_reserve_in_last() does not modify info->seq or
info->caller_id.  Any concurrent writer modifying these fields must
first recycle the slot with a new descriptor ID.

If a reader overlaps with that concurrent writer, desc_read() re-reads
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
index c0cb8aef5bfd..97d18ee93d12 100644
--- a/kernel/printk/printk_ringbuffer.c
+++ b/kernel/printk/printk_ringbuffer.c
@@ -496,13 +496,13 @@ static enum desc_state desc_read(struct prb_desc_ring *desc_ring,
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
-- 
2.43.0

