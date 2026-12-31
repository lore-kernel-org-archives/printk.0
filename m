Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798703594;
	b=bCTHluiSW3v7w+5VlmeYhIz2F70copE0DRfuLbwR4zSF1MF7llwbdxbYma/7NNQT/4my
	 iCcZf2hq0fDVuetdB9ft7MOpQrGMZnH4/m9cFDSP10r5XRUKyRp5H3vKWvMpdedQnFIK0
	 W7zbjU8pGwGER84uXebdzEnbiz4YywG6DCkCpGJ2ep5KM5o9kB847/z7AvDMPJTmKQuzc
	 +kToNlj4Pgm4XskmOFlP6PXuaWR2/T4LGxThjxlTGjagx+5NiDGSv4flEoRsMLLLkyTSr
	 /L6ZqbFlebM3JH4Pc3CHM9QaGQX87KGB4AtPqXsDMrDG/WTfQId++63rciY8XQoCxog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798703594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cMlSDSH5y/bRdG81NEbLPsvdfGblIIPxapJO7bf/DCs=;
	b=CtLZwHsBiJ2GQ7xVEk2pHWJUEhxVre+G+iPi5cjndY1T4FcwEOnmjXjMAdH+HVdEVogL
	 nyJbyf1VYLB89a3aTn7Ksp9qKq8fAtk1btltBJEk9XjIDwn54mxR4y3Lwa3wszCEeeojH
	 7yIyHSBILXUJ58TQqM3HNjj03vaDI/CKcKp8dcg2JLRybv337+bt3dqMY54+J6GxqY5ER
	 /LivVmjzSn8XdJ6HFX/Gav1qC9Zalf40k3J7hsU9ZQJ5j04nIGB99Aidt2kJhGNaz6LAq
	 v7+ne1sxNYegeknvgf+SiNtqdQb5z014Stjq8T8K9AcdDufDP5W4//ZbL9ekRcGIz8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YDeFRqO9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E46FD606A683
	for <printk@lists.linux.dev>; Thu, 31 Dec 2026 07:53:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E46FD606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YDeFRqO9
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-5607159eb85so96718211cf.3
        for <printk@lists.linux.dev>; Wed, 30 Dec 2026 23:53:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798703593; cv=none;
        d=google.com; s=arc-20260327;
        b=B+ykjMpOfA/gtDtWS8hIekwdrLliUDvK6kgcJQ/ln4QeIuh7Dur3UPN81i2WUPtYDj
         c854yz8tlLVy++tAwvfbkn2nrK2QXF3Gr99AXcSPFzuKbZqmA0RQhsWpWjj9XE4OdbtT
         ykF48GwE/vnBZkAdncuMKH428I+zc3RLHNc9GEtkvd0NUfUpm5XtLqNqu159hA7WhW8W
         JaWD90JOnfo6T4z0esgWGa1vUra9gegqrtbdfTLD/89/EQdJZHdZax9isWQlUOvEeatQ
         mjK61voaKy8hj7spiPyUvZvhRJsT46M+1YXZzawC594Zf9rWXuq3Ot0okO5AakruStCm
         h7KA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cMlSDSH5y/bRdG81NEbLPsvdfGblIIPxapJO7bf/DCs=;
        fh=YzuG/YGB0zDVHAnviPGrOOWv76nmD7XDxr+ZA8l1xYo=;
        b=OW34W0fSF6bQt0+8qfiUepmqpZyMZTsRITRp/zl147B2CZHVYd35CLfOluicS+EeTZ
         zf7CxEoG0lOQLBbiFDFRj4nom+PG78lbnemfxiguk1xMwMd5wT609Q9iNP65UGCDUHq7
         Vw/nDqSWmif+Y/2+K22Yc8nj3DV+iReugZlPbWmdU8SGc4VYo/uUbXABw1pqqfL7uwsh
         u6wJ/r1iH6326xEJmVgdaIgphEcdZD3HHNYSyTC6g3EyWVRCLAOBAq7Oh8t13LUoYx8C
         dUbV+FIDM/VGfgOkqLrltVpzrhaAcOsFJwTmi1vvLmOv9is+5lIlkZ+yqJygtKDa7Bfj
         cjlg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798703593; x=1799308393; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cMlSDSH5y/bRdG81NEbLPsvdfGblIIPxapJO7bf/DCs=;
        b=YDeFRqO97oIz7e6mx8lllDgsLT3kDedMwet8fJ86MUgORNXXip4IHRXJFTt/rGcouP
         LhrG2a7Zt8+65AAyWbKQHt19bsOnek/0DpFz1xZhH18JFPxgiEJp5iG4eNKdEFnFVW9W
         DN0VvXJNAx3T6JGJzb3kMZduDXrN+jDXH6+SZUVFS6gtsmAxwFzHYl4f2p5MYBEKlFYa
         +CO93TxLACM5jCg6o7n4/hllXHK2RcbaiFxm33RqKclR5EZnOG9x+TQWPXCJTfXvlN/d
         cBwKLqslAaS5hmkTQg02M1pfvGepjlpFEoNUsyC4KPEIzDTuCCjxrjxAz6qcwn0nYEqs
         jUXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798703593; x=1799308393;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cMlSDSH5y/bRdG81NEbLPsvdfGblIIPxapJO7bf/DCs=;
        b=u4rkpg2lws2+Av8qzozmwKJJWrVz8doze+6Lpr7+72uXxGtP2WekzUa3eCEiU0curF
         JuNaRPbLUKmD/a9ElIgcuhF/UdPaFMXsLnnZbC5lzMUQqMZxrHGfSllneuEATsa7Yvii
         J2cjObkPwib0BiTV19PXfj8mzyawhrew0QjjeaC3scINA5OvmJwclvWSPeWMVeDiwg1c
         nIU8sVp+5rIMJS5NusK34drRL5hIIY8nT5PDtgIaIGULvYrvCskEhCBF/zy/ADNrBLUv
         ZCEtbKyb8i8FVURL331FL6jawEkTi0Nla/E5HCcvy9aG1EWe/mb5BvnlnkWESVI6AO01
         BDjw==
X-Forwarded-Encrypted: i=1; AL+hErEOUBOZVX5rkybkWv+HPzq5EZX1ySWu8OFVcrZxoGlwnCEgzgUkTYJ1qg1eddDuNqdlG7OjPBw=@lists.linux.dev
X-Gm-Message-State: AB4q+uH2lfMp2rNgv8vAGgsbjzYZ23hNreRVuh4TUIKREuwS6XKg98uC
	4yYQCUDdQEzia91SFmZeOgnJZotUjsnBQZeiM1FwWK2S9SVPJ1GQtnchw4hHw46tkO/eluD48hu
	4esuoFxVEdkZoQRjirlGcR1+qExGsZaE=
X-Gm-Gg: AZFdTZfI7G5fnWWOSC6rtd525nSuC4cvtm5MQeBiKWZjaPlPiBm8TSy+ZYGanLg+Q9X
	6NQ7osqPYsJNB46+9t4Q3jaUxVXhQT9nIDIDHHgH/CV6Z3vOwncWAs6XgJY6+x3qTaoSOL6Hzfb
	1NA4HzYTqwOCGDMNZGmkYehJrVHEaG4MbcGWcwHY35axLmo1/oAacRTp4NxSYjuNHUKN3pM2cUi
	NMZWNPG2u/XNOYf4hQytAMhm5WmLiJqG5eR6YPfOcR9qKupi5ARLK3v+/LH3LR3P+nG/7FuxYxm
	3QY17Qq2hY1vJG/VRfbxNrCQkgIHJIyNyk7Bg+dtr5it9PMKxMkUZvJvMmfG4LtJrvikLCPy8EJ
	49YOzqNW5B1jowwGI5bywMiikfIn+pmOV/9vUdQ9ksC4gST90POJNOv11cKk=
X-Received: by 2002:a05:622a:305:b0:562:4f80:cce6 with SMTP id
 d75a77b69052e-5624f80cef2mr122184731cf.16.1798703592724; Wed, 30 Dec 2026
 23:53:12 -0800 (PST)
X-Mailing-List: printk@lists.linux.dev
List-Id: <printk.lists.linux.dev>
List-Post: <mailto:printk@lists.linux.dev>
List-Help: <mailto:printk+help@lists.linux.dev>
List-Subscribe: <mailto:printk+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:printk+unsubscribe@lists.linux.dev>
List-Owner: <mailto:printk+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261230132311.3226013-1-r772577952@gmail.com> <sashiko-outbox-292887@kernel.org>
In-Reply-To: <sashiko-outbox-292887@kernel.org>
From: Jiaming Zhang <r772577952@gmail.com>
Date: Thu, 31 Dec 2026 15:52:30 +0800
X-Gm-Features: Aa3M54rF7xmh1FOagXXwgxsdkFNSNV0WbiIM3gekxiPGQp4VbAsYcAHDWUOvGLA
Message-ID: <CANypQFbCnvTv2YAyUQCUTN4sQzNVJbHtW-m2SXBvFkcfrkd_Lw@mail.gmail.com>
Subject: Re: [PATCH] printk: ringbuffer: annotate speculative reads in desc_read()
To: sashiko-reviews@lists.linux.dev
Cc: Petr Mladek <pmladek@suse.com>, John Ogness <john.ogness@linutronix.de>, printk@lists.linux.dev, 
	Steven Rostedt <rostedt@goodmis.org>, Sergey Senozhatsky <senozhatsky@chromium.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<sashiko-bot@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=8830=E6=97=A5=E5=91=
=A8=E4=B8=89 21:36=E5=86=99=E9=81=93=EF=BC=9A
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] printk: data_race() in desc_read() masks reopened descriptor
>   ABA race
> --
>
> commit 1356d403c213c9ca810d78ffcff87714da3a1592
> Author: Jiaming Zhang <r772577952@gmail.com>
>
> printk: ringbuffer: annotate speculative reads in desc_read()
>
> This commit wraps the reads of desc->text_blk_lpos, info->seq, and
> info->caller_id in desc_read() with data_race() to silence KCSAN data-rac=
e
> reports.
>
> > diff --git a/kernel/printk/printk_ringbuffer.c b/kernel/printk/printk_r=
ingbuffer.c
> > index 46a79ec0940a7..8f109b7b271ac 100644
> > --- a/kernel/printk/printk_ringbuffer.c
> > +++ b/kernel/printk/printk_ringbuffer.c
> > @@ -492,13 +492,13 @@ static enum desc_state desc_read(struct prb_desc_=
ring *desc_ring,
> >        * cannot be used because of the atomic_t @state_var field.
> >        */
> >       if (desc_out) {
> > -             memcpy(&desc_out->text_blk_lpos, &desc->text_blk_lpos,
> > -                    sizeof(desc_out->text_blk_lpos)); /* LMM(desc_read=
:C) */
> > +             data_race(memcpy(&desc_out->text_blk_lpos, &desc->text_bl=
k_lpos,
> > +                              sizeof(desc_out->text_blk_lpos))); /* LM=
M(desc_read:C) */
> >       }
>
> [Severity: Medium]
> Does wrapping the memcpy() of desc->text_blk_lpos in data_race() mask a r=
eal
> ABA and torn-read race on reopened descriptors rather than a benign KCSAN
> report?
>
> The commit message assumes a concurrent writer always changes the descrip=
tor
> ID so desc_read() will return desc_miss on the second state_var check.  T=
hat
> does not hold for desc_committed descriptors: desc_read() only exits earl=
y
> for desc_miss and desc_reserved, and does not remember that it started in
> desc_committed.
>
> CPU0 (reader)                     CPU1 (writer)
> prb_read() -> desc_read()
>   read state_var: desc_committed
>   smp_rmb()
>                                   vprintk_store() -> prb_reserve_in_last(=
)
>                                     desc_reopen_last()
>                                       state_var =3D desc_reserved (same i=
d)
>                                     data_alloc()
>   memcpy(..., &desc->text_blk_lpos,   writes d->text_blk_lpos  <-- torn r=
ead
>          ...)
>                                     prb_final_commit()
>                                       state_var =3D desc_finalized (same =
id)
>   smp_rmb()
>   read state_var: desc_finalized
>   return desc_finalized  <-- stale/torn lpos accepted
>
> When prb_read() passes that torn or stale desc.text_blk_lpos to copy_data=
()
> -> get_data(), get_data() can fire WARN_ON_ONCE() and return NULL (-ENOEN=
T),
> causing _prb_read_valid() to permanently skip the valid finalized record.=
  If
> data_realloc() wrapped the block, prb_read() can also return stale text.
>
> Rather than hiding this race with data_race(), should desc_read() bail ou=
t
> early on desc_committed when desc_out is non-NULL, since every caller pas=
sing
> desc_out already rejects desc_committed?
>

Thanks for the review.  I have already sent the v2 patch.
