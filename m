Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796960181;
	b=1Oc3NlSs0wJCcH8B4tkzkWkPRqfC3zVNLLEwVNDuNBEVC9/6fBMOPJie353YgAQXdxK0
	 q9F5Ke9pKVEl8fgUMjxfgSeesV7INRo8uKStabnfC9ZoUfqvJzSWjuf72I9uzZZo51AF6
	 VaE56tbLtRRper7meSbj+NBxXySviIEmGryKBRHqiuzy0wMfxDbeLer+iCs9XksOYi1cx
	 0qgyK58qxr4hVzagY+RI4E/d1ZNMW4osJ6TgEnTzEz848ELnCyGmI36wz+GP1UaVjax79
	 Hx0XIO5Ny9XIePcGZ4gtG32TGPWmRZPROv3fwhxX8zOsB+5m0wXd7NCsxS0YgYL19pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=DKDKmYGMoaRAfx31mRs3Ez8nbtek47BTa5CnM70cTOM=;
	b=cm6IoZ0105uNXeix9hhhyb//ipXwoinhRo4R+afWGLp361SKzwzthfcJZN0Tzn+/i4i8
	 rYUe3N+uUDmBba6AOva+wLPRFfjas83MhEU4QFB62+KNjDL2dMo0dm3qRkP4uRsufhocp
	 YrdM8nJIWzNDOpB8cQ6zilTujPs7LGAjgjEQ1eA/qbKdciMJwK1JgiTsLlaOEYWlMf7rR
	 Gkli0zEnL/50ckJHlys1tnNOOFYh3CKsoamnxwKWXJxdukX0ByNAZ3Bu9MpMstwSOCfuF
	 NXJdXcHRmvDz0cGEhNoXTXuxE4hg74/Ih8kZdwpGp19ON5sJ5zWQCEz9ItksI3mLYoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="KI7kN/35";
	arc=none smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71C7D606A31A
	for <printk@lists.linux.dev>; Fri, 11 Dec 2026 03:36:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71C7D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=KI7kN/35
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b315dd057bso2815117b3.1
        for <printk@lists.linux.dev>; Thu, 10 Dec 2026 19:36:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796960180; x=1797564980; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DKDKmYGMoaRAfx31mRs3Ez8nbtek47BTa5CnM70cTOM=;
        b=KI7kN/351QK6tbLKnkFtcAU6ZhtfBTYkYVwyeU3KMdb8t5PPdULgDgD5WOGdXD9jED
         iFfv2m8ixG9fkrzkOoHqhkXSnpoxm2cXO3dGUu4AQedCBjRYJrK845nQIH7IQk8p/8iV
         rrT33y/AAza3vi2WleBiZzqdJ+6LqDAbIxeIs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796960180; x=1797564980;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DKDKmYGMoaRAfx31mRs3Ez8nbtek47BTa5CnM70cTOM=;
        b=dWRC4R45txmv1IvbqL2wJtb58+otcEWsPGR7hcgvHEPlG4rfVFaZGYoR3Eyjwyw0C4
         MZg9Ab+P51Ei8ZzvGSXNrdQAGouZuaehI0BDU+LpY+whngjRmDrAfBt1c0C8E6LIjOKH
         zWO35MMb8na3lzAzUOF06ITdSP1/477AeDqIlqnXm67/GZ01ydugYVfXclPy78DtdoKJ
         6r53AjLFTo6ILtuX+kj0n1UFSieIGMAuJP9yprZyN+C+Ur/1WXlPzrJROq2mhs7NcRTn
         znfSA1pTmB+TRyuQMzlqkRaEMsXq/hmHLXwANIDzj2tFzJRjBGdgepTu/4jkRGns1nZo
         zqNA==
X-Forwarded-Encrypted: i=1; AL+hErHWr9W93NnQ+jLu9p/XBX5UMZLj1OxO0dU5d+OBq85hcMdEn1YEEIyrPiYQl1FNKXIfOMg9OxA=@lists.linux.dev
X-Gm-Message-State: APuU4Z9K+BRvig1m48ZrI+erqeMBKKfxsOTNcxGB+A/3YGLt2A7ahO0c
	q0umfLWOs7TDL09V/B+XyIEOt+vGdAQHRUupuPZSyhlsjS83hl160BXNWpxlWi6FI4U=
X-Gm-Gg: AZFdTZf0ez6WqZQhIBWghTd6mkZz5Xw4jUZRnsFzbMQaMc6qSH2uzSeOJ6xuB0aVH6C
	44MdV/lL6C8QJIPaS6Iv1aquDEOzol2zFTzwfk1/FaNmDEBoMtnHzWL5aRUrB3XUn8POIFeMFAx
	CrxbWfZrRfpV1Con30IqPtJBHYPHAQ34f7JXLgbhQG33ouHMMTY6VystcDzMwdZCc/gifaxg5KQ
	bVTiJxSpTrlU75fVWF9qq7J8TChm7uXDU1rCEOnu4T+JMvGMOFV0pxMH+ZhCZ8ajwYCUWo/hksI
	3QFGTy99FoNkfMD8CfVYopKkebWnLL6DD+2QqBuUnwhcqNBpHM750NcH3ovPcZPq2IBkJ6HOf/5
	qaToLb5atELlXpZHSlh5KMhUSNj7EepFX1yDv17EL6esZSR4HuvSOuhzseLyjq5zfd24OBtedCH
	tzjOKhRFrvlSjpHSdFj1oMkkl5+vzvDKNRTlGdecHkNMEDAfM5/iTlVTMJnU3GcfaNaopMsTt2M
	Z9/kKaMkqD5/gPx49tcjl7vqq6tfVHz/M1HxvzPbsha9K1ZBgPt2n08rOnKIDs0/sefGNK/Cc7m
	2SNKkKR8oGgF27phnDOZR/41hOfZR4C42BtDAFUXe661/AgSM68bor30Eue5Zl/ACCnmurdnX/8
	QobXfPeeffwgsigmFTh+qRFFhsxi10+0nyxPpA354G4RC2/v5lRCjGvfI0JBs/HJzxZ/nGMfPpy
	8g6RZOxmuvHG/s2GsRG/d2Sz2pJZteaHCx/tq5Cu6cDVevABHbZwMPUHKSeX/ZS2J8I3QeTIp2C
	iqVz/EtY/8Vq3tWGEc=
X-Received: by 2002:a05:690c:c511:b0:8ae:a0c0:4643 with SMTP id 00721157ae682-8b75eaf4655mr7018847b3.26.1796960180441;
        Thu, 10 Dec 2026 19:36:20 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ea5ff43sm5352807b3.1.2026.12.10.19.36.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:36:19 -0800 (PST)
Date: Thu, 10 Dec 2026 22:36:17 -0500
From: Chris Down <chris@chrisdown.name>
To: sashiko-reviews@lists.linux.dev
Cc: Petr Mladek <pmladek@suse.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Sergey Senozhatsky <senozhatsky@chromium.org>,
 Steven Rostedt <rostedt@goodmis.org>,
 John Ogness <john.ogness@linutronix.de>,
 Geert Uytterhoeven <geert@linux-m68k.org>,
 Tony Lindgren <tony.lindgren@linux.intel.com>, kernel-team@fb.com,
 Joel Granados <joel.granados@kernel.org>, printk@lists.linux.dev,
 Breno Leitao <leitao@debian.org>, Xuanqiang Luo <xuanqiang.luo@linux.dev>,
 kernel-team@meta.com
Subject: Re: [PATCH v9 07/18] printk: Iterate registered consoles for delay
 suppression decisions
In-Reply-To: <sashiko-outbox-253301@kernel.org>
References: <cover.1796617059.git.chris@chrisdown.name>
 <1d31d23ffb33cc05170d84dcc2d688233f86b2d4.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253301@kernel.org>
Message-ID: <axtvsVLQbXgNWUZW@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

sashiko-bot@kernel.org writes:
>Should this loop skip unusable consoles with console_srcu_read_flags() and
>console_is_usable()?

Without this series printk_delay() doesn't look at the consoles at all, so
a message is already delayed with console=null or while every console is
suspended. This patch only stops delaying a message which every console's
loglevel filters out.

I'd like to keep it to that. The plan is to move the delay into the
console flush paths [0], where it only happens for a console which is
about to print the record, and that takes care of this case as well.

[0]: https://lore.kernel.org/r/aTw-nkRkuzQbFiLm@pathway
