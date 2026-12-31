Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798703427;
	b=s7WzklF1lWdH++46+u/NNJJgODNA0/FH4+Y7qdPfenjT9HMVrNHMdebOeS3zPKaEG0WA
	 tcNuFLaJE3oyo4SI1o444KnsB6Eckn/zPuoyAkmo6OTFsSl96rXkotHpeEkVZGWxupXRS
	 fhWcVeFzLwILZhxI7DrJus5MRTVUa9gNhKteBqMzDUl4siVlkTPKfiWBcr1AsjnKlYIIZ
	 qATDBlN9/uESlbLgOLMv1Ay8l4ibc68XuEziGM6I5cIRSl9X/Xqfs3b9AIVOg03Ks9H2e
	 JhqbMiXD1WuoX5dqqN1t4u9KrHPIxE6gUS1QPeyi8N+6IrRiZ4TSx6i3QFrxKYgHLNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798703427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zLAWML1zYIG7PNE4lM9LUYg83NAQIMLDn6Jo4B5cBd8=;
	b=0F8+KdsOLJD6HzBwyH6Vl2Pfe9c8/twzeFrYGzoE9U7ECAtZsSZyeGGdfuloQ7n8xKUg
	 Ii9hxbue8g9FK0zsBkAC0FXx2vqmtZBlh4/02wBW+GRG3WuUBCVOj+Hz+HS5cBi9wdxUV
	 h5gqIePhLdHNKW+d6i4l5SaREpugt79xJ2v1cdPw6RPWXA/iotJ3C1jctu52tJnTOftiF
	 20o6ItZKhz/TBht/SzgVctE7UXSmQSHHZzWlD31Td25Z42wmU6ANwv+HwZ4vGbyRcT+ig
	 x6fHMs6wZtUH/jkteCvR0cnXMB1kshCCQKrCPGsq4dh0DrNppbmhk1EwsMIQ0euHThA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wBlIEOrv;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BC03606A683
	for <printk@lists.linux.dev>; Thu, 31 Dec 2026 07:50:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BC03606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wBlIEOrv
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso4139725a12.0
        for <printk@lists.linux.dev>; Wed, 30 Dec 2026 23:50:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798703426; x=1799308226; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zLAWML1zYIG7PNE4lM9LUYg83NAQIMLDn6Jo4B5cBd8=;
        b=wBlIEOrvpzWSwxbpYlDtwQwQYEx7Y5RtdWmza9pN2yWR2CgqR0xqBGJGXj3zT1YI9E
         i256H1Vbjq/TzxM1W0HDHskTeyUgsj1yDxWLXwvLjXDlqntPAZLnNWhEKsLNUwsqju/b
         Tk3nUaPowG2HhCrN5mToDrzprugZN3NHCRfaoVnZj5uIKkmu1btCWybeONiVhoBWkbG4
         pv1XDBX4iXnHNUT113JI17I48iMilgwtdnu9ORnLgi6skZiFqJLtxZhJTXd87bVOdOsW
         hCIwM1UVyHR7AgVBHUGCESg+LhQo7CgbNLPI/1vt8f3hg+GpDkLXs6IAl9TX/rkymRpy
         /Kcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798703426; x=1799308226;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zLAWML1zYIG7PNE4lM9LUYg83NAQIMLDn6Jo4B5cBd8=;
        b=MrXK5Q8YyyoKgtTzXFOSMjwN8xu6Dqfb/9EeAd9pPu+gzfBAodois23byijN9Da3Gh
         qsACPGqVwqXPve70IHshlWXoV74sQVejKdRke0b8uDOc2lI82Xp/ripvKeuDtVB7UEeE
         uxfSGNNrqiNWwTngfaP7K+4QBucUaV/VM9G+j6RNf8WbjP9qMKjnVmEbeTTw9O7Qmnr1
         2XFWEH+fejnxbUM9I5IRPpypkuOx3JnkiK/8la7WI2ATqSIUNfDKdVKSshqCSxVzXuQt
         eN/eL5/4yvpBnNx/5KDid8Yc8mMJmrAykTGbuI0gsf+bjx4BfzL/w0RTmmnCKGUNu3nC
         d3lA==
X-Forwarded-Encrypted: i=1; AL+hErGL+v8EqXENdYOyh+GjqjOQbgdYRt4FNrjdTFOTqcr8cZwuP15n2MnVaCkl4ujV3C1lbR5ALjQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uHvDQWBsMFn9eaT8QwZZZiTWnQaVoounFpGh0CnYVURpcD/yKpG
	fN5Ir2qRmq+YsSp7nJdQeME3ObWvavMetx2hpCud4Z+1YRrdghYHABnk2H/a4A==
X-Gm-Gg: AZFdTZcLv3UWA0bMoEtVQSpJQPsY8GLFxI6WQWbeN/UE6YiHxp7am4jvPgKDraI/mtC
	fB7TxdqpeneZ9v8RpDq76WxrEhu528f+PbboE3/rfzyTq0Xc/UqMXU50G6wl72MmD7KzACcdKXW
	bZ4/ewuMrHYjTAyUAm9ledmZ6SNNYyGx96y8IGtuD/EmaMi8dc/tQ1yVmHQjqZz/rSswjF9HIPu
	H2Mjk0NsOEhCCFb5W/nfpav9fc+a2AA39A+myD2KCF5dsUOY4XfpgK3Z0imLunFOhLu4TOFVljJ
	B7gzM91xWEy69H9Iqh+v7NyPd59qiGpLRMUP0RicYE4MR1/cXmwbaozv/QHZfH6kPFeo7NdK3u0
	JNKoALImHHHx5ONoK0q+TRpr+GLeS+pztOdbJElX6nC3bFXBVyPbYxJpsdYzYl4v6vAVoZwM0Mg
	Ft85IJmA8Fe/9RIvdmgMiBX7bRYAauGwH1bwUgTxKd7CBDdq5/+BfeK82MZQtO1JVRuVu51/9gC
	Ex/osGZsVDMu/PO6DoqMpmOEdsasgnJ409GuNdRhSwLaHnRJMvY35eKKvDSDzCsAvdQax7XpxCO
	lGTOKk3pn3EYiAEI+SQLEiIscf5gGuMzS+5UgzaPpklPgRoqG565OHqDxtt4g32B
X-Received: by 2002:a17:90b:3c41:b0:3bb:7a8b:5374 with SMTP id 98e67ed59e1d1-3bbbb8dd673mr22400190a91.54.1798703426222;
        Wed, 30 Dec 2026 23:50:26 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([123.124.147.27])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7a433861sm58191804a91.17.2026.12.30.23.50.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:50:25 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: Petr Mladek <pmladek@suse.com>,
	John Ogness <john.ogness@linutronix.de>,
	printk@lists.linux.dev
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] printk: ringbuffer: avoid reading committed descriptor in desc_read()
Date: Thu, 31 Dec 2026 15:50:18 +0800
Message-ID: <20261231075019.3311510-1-r772577952@gmail.com>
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

Before copying descriptor fields, desc_read() only exits early when the
initial state is desc_miss or desc_reserved.  It does not reject
desc_committed and does not remember that it started in desc_committed.

A descriptor in the desc_committed state can still be reopened by
prb_reserve_in_last() back to desc_reserved while keeping the same
descriptor ID.  While reopened, data_alloc() or data_realloc() can
update desc->text_blk_lpos before prb_final_commit() transitions the
descriptor to desc_finalized.

If desc_read() starts in desc_committed and copies desc->text_blk_lpos
during that window, its second state_var check sees desc_finalized with
the matching ID and accepts the stale or corrupted text_blk_lpos.  In
prb_read(), get_data() can then trigger WARN_ON_ONCE() or reject the
record, making _prb_read_valid() skip it.

Additionally, if data_realloc() wraps the block to the start of the data
ring while the old block still has enough space for the updated
text_len, prb_read() can also access stale bytes from the old block.

Exit early in desc_read() when desc_out is not NULL and the initial
state is desc_committed, matching all callers that pass desc_out and
already reject desc_committed.

Fixes: 4cfc7258f876 ("printk: ringbuffer: add finalization/extension support")
Cc: stable@vger.kernel.org # 5.18+: 267f1127c0f4: printk_ringbuffer: Avoid needless read of prb_desc
Signed-off-by: Jiaming Zhang <r772577952@gmail.com>
---
Changes in v2:
- Add patch 1 to fix the potential reopened desc_committed ABA race.
- Rebase patch 2 onto patch 1 and update its commit log accordingly.
- v1: https://lore.kernel.org/printk/20261230132311.3226013-1-r772577952@gmail.com/

 kernel/printk/printk_ringbuffer.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/kernel/printk/printk_ringbuffer.c b/kernel/printk/printk_ringbuffer.c
index 46a79ec0940a..c0cb8aef5bfd 100644
--- a/kernel/printk/printk_ringbuffer.c
+++ b/kernel/printk/printk_ringbuffer.c
@@ -444,7 +444,9 @@ static enum desc_state get_desc_state(unsigned long id,
  * Optionally, a copy of the descriptor, sequence number and/or caller ID can
  * be retrieved. However, (with the exception of @desc_out->state_var) all
  * retrieved values are invalid if the descriptor is in an inconsistent state
- * (miss or reserved).
+ * (miss or reserved). If @desc_out is not NULL, values are also not
+ * retrieved for the committed state because a committed descriptor can still
+ * be reopened with the same ID and have its @text_blk_lpos modified.
  */
 static enum desc_state desc_read(struct prb_desc_ring *desc_ring,
 				 unsigned long id, struct prb_desc *desc_out,
@@ -459,11 +461,13 @@ static enum desc_state desc_read(struct prb_desc_ring *desc_ring,
 	/* Check the descriptor state. */
 	state_val = atomic_long_read(state_var); /* LMM(desc_read:A) */
 	d_state = get_desc_state(id, state_val);
-	if (d_state == desc_miss || d_state == desc_reserved) {
+	if (d_state == desc_miss || d_state == desc_reserved ||
+	    (desc_out && d_state == desc_committed)) {
 		/*
-		 * The descriptor is in an inconsistent state. Set at least
-		 * @state_var so that the caller can see the details of
-		 * the inconsistent state.
+		 * The descriptor is in an inconsistent state, or may still be
+		 * reopened with the same ID to modify @text_blk_lpos while
+		 * committed. Set at least @state_var so that the caller can
+		 * see the details of the state.
 		 */
 		goto out;
 	}

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.43.0

