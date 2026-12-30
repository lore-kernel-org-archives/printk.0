Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798637785;
	b=s0cvPMz3vvbwe7dkNQ8GvrEj7YTFR1edinXho462u5pdCa3yVI4YmxVMsepo5mq2tM8c
	 k+RG0n6katlCeK3E/ZLH+hP5kFVZ0ezzjGel0R8xuUj1dofVvPshnkAa8KlxhGZZjbZk6
	 w0a6pRbYeMsdPBQDeVwySSxoDHw/kNtnt5TjCsj3/o7TK1FtRl+YUU1b6C9lfz5ODUYjE
	 RebYNPaPZy87N6g8ldEBNE98dCzra40C7Nm4tb+ppZyAQUO2L2XIvtMCYRKeV8GEY3kru
	 8vxpSdIRzBvesufCVVxz/4eDjc3ybd11BI/JUg5/Pqa91diPwymRb8EXkzdfvgeDcnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637785;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NqSTIklmhxbj98LQ+i4tBT3r7VhyVZJJCQyCqaALtEA=;
	b=qTbuLW44A9PQlTXxpr577jJLL0zKmbM4WMcMXX1+E8+NrctZFlLn62cN7c9bDQehL3kR
	 BNhGUs8xfqfcAeNdJHFGMEyGll2wJK2c+RkT+VEs6iz/7Kcb1t95Nb89uOZKpEg52YhDy
	 /xc3NNUJ59cpAfCEv0pDpviKKGfzBdQpngtIWavFxEe0BWLaXxN2Mld05ouZJICL6aiNK
	 IQrwAx7jsJe4H3IHWliP+z1x2F3Vi3FzxFUN53CJdDoKutCWSl0wms5TTCtD7oN1h2ONu
	 gZrX6r/7+tzrJ+niyIVhpcnIW2B9A74+Mg7Wy+j/Z/WtZ1u8eWmylpJ4Bfczu7X2gNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I5V79V97;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C544606A31F
	for <printk@lists.linux.dev>; Wed, 30 Dec 2026 13:36:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I5V79V97
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BAC601F000D9;
	Wed, 30 Dec 2026 13:36:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798637785;
	bh=NqSTIklmhxbj98LQ+i4tBT3r7VhyVZJJCQyCqaALtEA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I5V79V97mu+NYc3i+jkUBzeZVUpMHxE/tN+8JtCXWi47iGx9kQf6kFjx9RfIMTCas
	 MxzVBwYRxd01nJkZO3s1qK0KH+0CgD/zy4X5e7n5YSY1RmNYhYGy2nRx4vFihpUB9A
	 qbkCsxOfVfVCwG9hQ+atmdLDZWGSWjz6Ai377uPtd5sdVbPuJIGDw2IIaweWQGGK3I
	 LY105qy2e5/jnlmCH2sHGGdgx9Q523Cl0lhLrakXoMzS8BpuSRtaC6nosJj59rtL/e
	 sm1rt1rxJo4owusptnj3+CrDpPtwG7+hKatm+F/xOAzKpCKdA4cox1Ba46iWMuXEZH
	 PbI5GRFkxsUTQ==
Message-ID: <sashiko-outbox-292887@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] printk: ringbuffer: annotate speculative reads in
 desc_read()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiaming Zhang" <r772577952@gmail.com>, "Petr Mladek" <pmladek@suse.com>, "John
 Ogness" <john.ogness@linutronix.de>, printk@lists.linux.dev
Cc: "Steven Rostedt" <rostedt@goodmis.org>, "Sergey Senozhatsky" <senozhatsky@chromium.org>
In-Reply-To: <20261230132311.3226013-1-r772577952@gmail.com>
References: <20261230132311.3226013-1-r772577952@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: printk@lists.linux.dev
List-Id: <printk.lists.linux.dev>
List-Post: <mailto:printk@lists.linux.dev>
List-Help: <mailto:printk+help@lists.linux.dev>
List-Subscribe: <mailto:printk+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:printk+unsubscribe@lists.linux.dev>
List-Owner: <mailto:printk+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 13:36:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] printk: data_race() in desc_read() masks reopened descriptor
  ABA race
--

commit 1356d403c213c9ca810d78ffcff87714da3a1592
Author: Jiaming Zhang <r772577952@gmail.com>

printk: ringbuffer: annotate speculative reads in desc_read()

This commit wraps the reads of desc->text_blk_lpos, info->seq, and
info->caller_id in desc_read() with data_race() to silence KCSAN data-race
reports.

> diff --git a/kernel/printk/printk_ringbuffer.c b/kernel/printk/printk_rin=
gbuffer.c
> index 46a79ec0940a7..8f109b7b271ac 100644
> --- a/kernel/printk/printk_ringbuffer.c
> +++ b/kernel/printk/printk_ringbuffer.c
> @@ -492,13 +492,13 @@ static enum desc_state desc_read(struct prb_desc_ri=
ng *desc_ring,
>  	 * cannot be used because of the atomic_t @state_var field.
>  	 */
>  	if (desc_out) {
> -		memcpy(&desc_out->text_blk_lpos, &desc->text_blk_lpos,
> -		       sizeof(desc_out->text_blk_lpos)); /* LMM(desc_read:C) */
> +		data_race(memcpy(&desc_out->text_blk_lpos, &desc->text_blk_lpos,
> +				 sizeof(desc_out->text_blk_lpos))); /* LMM(desc_read:C) */
>  	}

[Severity: Medium]
Does wrapping the memcpy() of desc->text_blk_lpos in data_race() mask a real
ABA and torn-read race on reopened descriptors rather than a benign KCSAN
report?

The commit message assumes a concurrent writer always changes the descriptor
ID so desc_read() will return desc_miss on the second state_var check.  That
does not hold for desc_committed descriptors: desc_read() only exits early
for desc_miss and desc_reserved, and does not remember that it started in
desc_committed.

CPU0 (reader)                     CPU1 (writer)
prb_read() -> desc_read()
  read state_var: desc_committed
  smp_rmb()
                                  vprintk_store() -> prb_reserve_in_last()
                                    desc_reopen_last()
                                      state_var =3D desc_reserved (same id)
                                    data_alloc()
  memcpy(..., &desc->text_blk_lpos,   writes d->text_blk_lpos  <-- torn read
         ...)
                                    prb_final_commit()
                                      state_var =3D desc_finalized (same id)
  smp_rmb()
  read state_var: desc_finalized
  return desc_finalized  <-- stale/torn lpos accepted

When prb_read() passes that torn or stale desc.text_blk_lpos to copy_data()
-> get_data(), get_data() can fire WARN_ON_ONCE() and return NULL (-ENOENT),
causing _prb_read_valid() to permanently skip the valid finalized record.  =
If
data_realloc() wrapped the block, prb_read() can also return stale text.

Rather than hiding this race with data_race(), should desc_read() bail out
early on desc_committed when desc_out is non-NULL, since every caller passi=
ng
desc_out already rejects desc_committed?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230132311.3226=
013-1-r772577952@gmail.com?part=3D1
