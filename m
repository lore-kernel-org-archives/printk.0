Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866184;
	b=BjtofXm2P9a7GTraSE7fjaoKBnjd/pt3L5tsDLeAY9zxeKAndyqRChIr6PuzxcMFx+gA
	 GhkETKx2K5l1TRml0KjlKbu1JWG7iDcoKA3O+S1+IlA7VWqdaf3VuOqC5q1zI1m3XDI8e
	 9Tx1OUZMAj5/sMU6chi1PypjAC0kN8oEmO5qlezQjVjAy1dCgpWpo/h9m2bCtLfbNIgb/
	 JnsQH1fJ5U8Lvn3AmvWVpWhxWHBFUXlfHKY35TqILzgq1eXkFaw1sHBAZeP9B4xBrpdNK
	 NsBzXtxDyNOspbAWHgiwfQA1du2Ap6rhiJGDiMh1DPV/aTdYm0Cjr3DrU5AS78KETZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=p9UcT3JYtRamQkdJwOZHmBYOxcc4jY+TSneFQsjR3XI=;
	b=nNTkhW0ezAz+pcq7cvJXH30b3J9LwVd+eiuxHeUnyw5Z//KwCR/qTrWK+93qBwLPz5e8
	 3880y1keSFfNYUFRmwjt/N9wX3y/O/cIxkV5BrpcMvDPk2COfwnSe7uMD9LmvFkLQ6zY3
	 rARku7HU8ZVXXktVy3KDIhELlj/6/5URsGj4WFt1/Oa9iDcDa7U8MzW8q+qwhm68FrapG
	 Kn8ITmwGHiXBfThF30v3ufLL7AE3buEI+/75FP+Ih/vjlCVePVurKB5GYFIlg40s+YB44
	 fXiWnFYtcP9NE+w5tybSlvl2M56GBHo590haFbStk97Vlg2IpMl2BoqA/2Kg/tg9xig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ooO4TrD2;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68F88606A31A
	for <printk@lists.linux.dev>; Mon, 21 Dec 2026 15:16:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68F88606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ooO4TrD2
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so39823135e9.2
        for <printk@lists.linux.dev>; Mon, 21 Dec 2026 07:16:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797866183; x=1798470983; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=p9UcT3JYtRamQkdJwOZHmBYOxcc4jY+TSneFQsjR3XI=;
        b=ooO4TrD2zR0KAoFVkUMy8ClszE6a/jZXoDWIyfQ9ep9v+UCo3wvLXKKZKbtIL0CNyy
         EJHFr8kfK312co+ncp293uDG7UytXEy9xK6MsStc+WJEq7H0Y+ClGMBnc9LC7ANjWL6J
         bv+bxJ+FKAAwqMaCk1pyPj13EbEVWCM4EQ9s0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797866183; x=1798470983;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p9UcT3JYtRamQkdJwOZHmBYOxcc4jY+TSneFQsjR3XI=;
        b=vf0hQ+t0wR2jpobkq1s+ZPYf81RoYUIrArP7lEsLJT+dxndQwnfo2aR5Or8DlvBvjW
         gd3oi6pw+9b8wmwp10NHd+fflXMxOcjplvIVhOO1fWRMVKGWXFH/1Tv/Ez5xOW+bCWns
         6RuNrVFcrOmC7L6keg2BLjIFZongGnMM/KXKsnu0VBSO0rF89ia2LmVxJJ0R35rx2tTH
         xCXKa5IkAkXdEByo2+I30SXKQ6MztyJC3iWTSulLO+Y2z4en9GUoXLJzt8YspCEnNkLm
         /z4o2P41i1yR+X9AyBwlbX3iX60jLf0pxKjBBTrHScubD8cN6lSazCGYPs+1j89V1CNH
         ppxw==
X-Forwarded-Encrypted: i=1; AL+hErHjwszof5kz1jN5PKfbm22MBh/4Nf3WDlMGT5H4CGNikGq5ffLlLsB44J/BRN86J3qrsRDuiEM=@lists.linux.dev
X-Gm-Message-State: AB4q+uFJEjt8WH0DBN0zZJRWF+8fdHwNajui5ZphT1vKa3VFNex5K3vw
	r8GpsuCL/BnsXmtQ0kgIwqJBnvs723B9W8jsicWy3quQKqe1GaGr63mWBG3yNz1Iikk=
X-Gm-Gg: AZFdTZfOTUyqDivnG8ucbl2E2DlO6M6GIt7Cd+8KqggOmmzLaLmS5OOHaewmCmfKKs+
	eqIIRhTvyiajqM/wkf6hsIx/F+iau8Jgee919FAY5ajqp5muBGTM4sj3A9OUnIhnEYZOZLnPBx6
	BeKbfvxBGVBwe4mjNDpGb/Dr0AFF9rs+GNpFuolCKra3pUfuF+rfmYQAF+qMHDb0xEYl/odiFYB
	5oDPF50BGNI2AB8hL7rbvHgOFjjyC+gm5OT9RWzVB3YNVqAH8GPMep0tAbrT/1D85wNH1Cahfq0
	ZlR8VMQYMMyyZc6Jb+GXvFrV0ijSqwskYoYcgQS9sWcM5WT10zJFhS6EzFnt3hdaM86Nhy6VuRt
	8n9PmyCQb/Mds0MA/KdPZrT47SbhniOLq4w2qOCJXzlZvFKdCtXPDKoic1ENrN3tey0Y0eM9rLT
	PBKwBqUtTN0OGViFu+3EQdaAM/hlbuTor92/eeFxHtCp0Wsna5kckbi5v8c9PFApwDn44yidA4b
	wy+mvuLmgIKeRp1SoxoqNBNmS3IXKQGxHFnri/+NQ9h10fgKiuZgEiBxl2rPVp+PpQUVpZRG0hR
	vOv6A9kbxjiuoqorA2yb+MkNjcdM3JNMCfiTRM0EgPo1q7qjJ1ffQTI3BNSv6V83LLqBBmh4iSi
	xNqDv7sCzM1CpZRDNL4rCegIEIdBSEUk1nCOpJdYCmF9YcNvaPuHAnZkjayue2nVpTn42fopv/3
	IcdDNTV+ubQE97FB/GjFJnJJ8QUHOAYxkvQdHOctTlhRG0bI2/jhRYT/Z63VVf/hRSlLN8RN5qa
	g25NNhcmQ==
X-Received: by 2002:a05:600c:4443:b0:4bd:cc46:866b with SMTP id 5b1f17b1804b1-4bdcc4686e7mr19808075e9.12.1797866182713;
        Mon, 21 Dec 2026 07:16:22 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f460f8sm18846705f8f.18.2026.12.21.07.16.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:16:21 -0800 (PST)
Date: Mon, 21 Dec 2026 15:16:18 +0000
From: Chris Down <chris@chrisdown.name>
To: Petr Mladek <pmladek@suse.com>
Cc: linux-kernel@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	John Ogness <john.ogness@linutronix.de>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Tony Lindgren <tony.lindgren@linux.intel.com>, kernel-team@fb.com,
	Joel Granados <joel.granados@kernel.org>, printk@lists.linux.dev,
	Breno Leitao <leitao@debian.org>,
	Xuanqiang Luo <xuanqiang.luo@linux.dev>, kernel-team@meta.com
Subject: Re: [PATCH v9 08/18] printk: Add synchronisation for concurrent
 console state changes
Message-ID: <aylCwhZQ33IRTA1J@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
 <94ea2351bc9fef9ac069d6b842f14af4597b627c.1796617059.git.chris@chrisdown.name>
 <ayE6EKwD0RpJlxaM@pathway.suse.cz>
X-Mailing-List: printk@lists.linux.dev
List-Id: <printk.lists.linux.dev>
List-Post: <mailto:printk@lists.linux.dev>
List-Help: <mailto:printk+help@lists.linux.dev>
List-Subscribe: <mailto:printk+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:printk+unsubscribe@lists.linux.dev>
List-Owner: <mailto:printk+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayE6EKwD0RpJlxaM@pathway.suse.cz>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Petr,

Petr Mladek writes:
>Note that the race can be fixed without any locking also by
>forcing the minimal loglevel via a global variable, see
>the POC at
>https://lore.kernel.org/all/axhNCyVB6UzOxJe9@pathway.suse.cz/

Agreed. Given your reply on patch 11 as well I'd rather do that now than
carry the saved state for another version, so v10 drops this patch and
adds force_minimum_loglevel in its place.

Thanks!

Chris
