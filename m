Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866167;
	b=Y8k9Crf+mY1LjGF9pojCP8iLg8Gz0vEM/Ugix71ieN1sPQXI7JyFwz6ds4XMKwrbs2pe
	 gwmcreICuUTnEiWAUeMhCPKKuKglq6uZHKMP2EsEZVa+NVGMPkasrmBUsUJ+SPgu+qIaV
	 +NWIahDIBcl8Ktqu0S/yJOinOrON33+iwp1ngboaVubFve8wdzLKcTnHocJ3VS/9UXgNe
	 AmM7qD6ftdbkUXumMIK1YHU5e59P0GFjzjQ3ipVIQ+8Mb9bKiglHfnGUuTz/z1/1NItAc
	 W9mYvkqbfYVdYyvxV2G9P77GvREywkIP4WPAL9NG49vYJEs93RsB5iY8ph/Jc5wsELg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=b72CnJ+kI0WRP9EZ/02Hq+HATqg6t6s4z42fArTdP+E=;
	b=nk42vcZMfmkXaeABorSuc/6FvX3jRPYhqy0ZLJZe6Pd3x03vg/FcIdmoQorVzcdzzJna
	 Z6nzzKFa1wOs69fE5Ol+a4HLyk0NfpInrNFpxzN/sZJxyI0dAFTzHnuj9srTOIM702Jnn
	 U45Eg+ezDu9ZwaO9k5uRj48f5YOK2g644+eg8ebr3+Iy8IpKPDlo3+j1w74H6E0xn2VEk
	 WKYQQBJ47qgdU5PKpdsPYxWmscpPlgEIlFvu77nOPKJJjqSkuGd9MS5mjb5CwE3IgAuuP
	 6jiMz/0Tl5ZCun46CsqfEOMP9Vzc5+0O3xddcw6oX/+ljvZs0pUjFvS6yfogCtY+RDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=fnoT+neT;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B218606A334
	for <printk@lists.linux.dev>; Mon, 21 Dec 2026 15:16:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B218606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=fnoT+neT
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ed5ab3b0bfso2650947f8f.2
        for <printk@lists.linux.dev>; Mon, 21 Dec 2026 07:16:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797866166; x=1798470966; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=b72CnJ+kI0WRP9EZ/02Hq+HATqg6t6s4z42fArTdP+E=;
        b=fnoT+neT/DmfFaNs3Ncna0SHSFP9U6/1EQbvPVDOxYsgcvRjf5InmP6zkBAkHPggQi
         BxaDNwuA9oJcDg8bI6xZbFQENa6TB0exCjDFtG2HbOMZkGqtfKXIBm6+bIrTgFnoCEoG
         IY6p8l8rCUN/hqz8KOjKEcRSIYnfI9s/uXdyU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797866166; x=1798470966;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b72CnJ+kI0WRP9EZ/02Hq+HATqg6t6s4z42fArTdP+E=;
        b=N2AVqaxg7gRj0Wg8n1CbP6K0y+bJZSi8AHDHPmBvac+tFC95cQ0JqX/odn13VX575l
         X4cuk+7ImvoUw3xrrHX03uTjeM4mBcVfMHf/jZspz3y2ZYpL7Xe2QabL0EAu/CSTqNdz
         BOesrERk0TtaqSd+6wRHd95Yk1FkQ1xsFZvnqb7EHTdz/+KsvkSMIcKOXZVWU61uTngn
         THaCnNEShI9mUkxcda7yUOlWb2zsRykEEknCQObXFqFrXIwnB4sz18AoGks6NvFixR1w
         +RrE3R3N97lcAouN7icLA257VFPvCkr4pMEMpyd+a1ZKJytgvYVrAseWJS1pgzRb0dQ/
         KOLQ==
X-Forwarded-Encrypted: i=1; AL+hErEHd8Ep3L4gD5/MKxsMa5MWw9gciLNaWu5ff6MV82B9vYhilgg48Vj21M+2Lm5yPAbrkJcAZvc=@lists.linux.dev
X-Gm-Message-State: AB4q+uGZuKycYHk+4AkStvMy50KGf+ww2n9QKn/ohCFp5p8fkYnzWFhk
	bkssCUKeAHYS7617MGUPs4sFx+xbxlnnXTuzAvJQO9cOkrOgsJa6mqAUbjBimSAUGyw=
X-Gm-Gg: AZFdTZdB1sIXrhU+d8Q0aGop/0SIJR6XjT/os+2gZ6GD7YpBK7wGvMM+oaDIbsPTmKf
	phVvf6Hq+JEAN6QLU3hhwb+H42HjD/JItH0dSLu6bNEblcxomkiOCrakpicqddnMjk+GEmE8uPx
	bzwV9m3LhPOb9v3MauVTeEhxGogS32bD/vsbx6rqaiwy37B35j0fVwR/xV8LfG+uvomt44CcW8y
	4UHpLbL9wh7MLTdCeqI4YyFU5guMCYi3kAYS4BtjkZ3N4ysRzPmVTPZXedcX4QdGWLrEnrP5a7f
	5vpPaBX0lTOj3tbiQQRGnjAyTKkUnzj+bT6kf5xFynZ1TOrUmmswxmZRlJhRsBa2/vM2imeV5FG
	LxKSkFzvSgpfjUcWsMKo2eIcfQjp/6JN/x9aZcnik/CsnT6dP0BorSkl1++cbx5WCCB4CTBy1P9
	BbUHkSfPQHQiwp1yIEYNawoELTYsGH0BLcEF8cw+5xkmc6e4wmUvP+EFZbuSQ0W0DxXh0d+T3O8
	NlpzSDFYB6T/o+S80hkOJh+M29tomFehqrLfMW2495NA0FX40C/BDLbq5rc1Wu6K2r0cZ9v3mU6
	xLKeK9CNq15siVV1dgMp59TlVpGaU6fWGn+Zv/adE14QYWmL/OH8m5xDxhYzHQveH9A27/YDQ9t
	moXJyxvV48QC3JTqpsqyH0wwMUI573LDC4ZCX43NGmlaESyc6XZW+50xxhr0zARqmammrlXeYuh
	rFw6KRUTDnLDtfT57dY3jYL7lZYooBS14iLppBwavsVYGA8haAKsCqyWqeCbFYbuMj6yG3AzUBc
	duF+fgehzk=
X-Received: by 2002:a05:6000:26ca:b0:4ef:1733:990 with SMTP id ffacd0b85a97d-4ef17330af1mr13062345f8f.33.1797866165830;
        Mon, 21 Dec 2026 07:16:05 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f460ecsm17872416f8f.14.2026.12.21.07.16.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:16:04 -0800 (PST)
Date: Mon, 21 Dec 2026 15:16:02 +0000
From: Chris Down <chris@chrisdown.name>
To: Petr Mladek <pmladek@suse.com>
Cc: sashiko-reviews@lists.linux.dev,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	John Ogness <john.ogness@linutronix.de>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Tony Lindgren <tony.lindgren@linux.intel.com>, kernel-team@fb.com,
	Joel Granados <joel.granados@kernel.org>, printk@lists.linux.dev,
	Breno Leitao <leitao@debian.org>,
	Xuanqiang Luo <xuanqiang.luo@linux.dev>, kernel-team@meta.com
Subject: Re: [PATCH v9 04/18] printk: Pass the effective loglevel to
 printk_get_next_message()
Message-ID: <aylCssBubaE0nMnp@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
 <4e07ff0540a4d2ba36549cfd619ec77ba0a44102.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253276@kernel.org>
 <axtvrdTnNAbibY6V@chrisdown.name>
 <axwm0OuMqe9xqXSc@pathway>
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
In-Reply-To: <axwm0OuMqe9xqXSc@pathway>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Petr,

Petr Mladek writes:
>Honestly, I would ignore this race. The setting of global
>console_loglevel and flushing consoles is asynchronous
>and this racy by definition.

Fair enough.

>IMHO, the solution with passing struct console *con (maybe NULL)
>might be cleaner after all.

I like that better than a special value for devkmsg_read() as well, and
that way force_minimum_loglevel can't get in the way of it. I'll do that
in v10, with the console only handed on to suppress_message_printing() as
John asks. (That also means the loglevel is read after the record again,
as it was before this patch.)

Thanks!

Chris
