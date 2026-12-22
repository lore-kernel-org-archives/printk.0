Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797963697;
	b=g9jKFWpm/RhcVVLSIati1+9vdJ1GH96xZMCYwlySlQapPZEmMx24R8mIOArmpAbmiPcc
	 krr7O5fJDwkjLjd+wKWeoinoSJ0EPCsTOCKdH9ou5+74zQKYgPifBoNz3rIyH/OvEw9EO
	 pFMYr7t9h0poN+Sp2QtLtqYX9OTKDOAmQsOjnZryhb2HYN762nP5hv+mt8uOYx523tVGv
	 2czNx2zQfSdhSVhtxJ3X0usWXQqodgJwvmB8/RazARW5idD8VDDZwGxV1KXZYL753Yr/z
	 Z5dWspQjzE9aVFwR4n6sCIQ4nsuHbQCCuXq+R4MesOw3jWL7XA2wirRRfXajNkKa+mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963697;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=0tH5PtVwi5YhWcXA9xG8uLYpBxJeqLBM/Pvs2v75MKI=;
	b=G7eQTW1BUC+yG05D+6/yaheyzM/KXJsWw2x+ZqyexQzv8jp7GoMs77tIc3opJf93ulVo
	 IKUjAMbQXYCmJw9Wks3ggInSGYDFTB0Hb5fs7nF+cRYDrGY0VPAW/YRY7JZR00/0DWDZe
	 uAMpURBHEKMU06IQABTt2d5wYvRGtShNZOq1UMYdiv3OLNXE0CQ9q20ZoAusdqwnPfBXJ
	 9EYaWcN8oxqF0VEWDK9LbDhR7ujNVygnzM05tIyp0TBvled+3IK46jKFBixrEw3BQE5O6
	 1u6WqiVNLzy2oziewI7xTWhoXxS495UkBNF0cUIabaNv/Dg/uQs4GSQNbMm7Vqwe37A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=XJHToCas;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AC50606A333
	for <printk@lists.linux.dev>; Tue, 22 Dec 2026 18:21:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AC50606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=XJHToCas
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5588e01920so235260466b.0
        for <printk@lists.linux.dev>; Tue, 22 Dec 2026 10:21:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797963695; x=1798568495; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0tH5PtVwi5YhWcXA9xG8uLYpBxJeqLBM/Pvs2v75MKI=;
        b=XJHToCasI4x8je6Wj+KlGL7r1nezNo6nOhALvqBC2mc84OstKGYH5bFdYtp1kYGjwa
         TZweHyv58RseLrV1iLWRQp67fgqwNuWobx2ctryrksssKqnTZaX31QlSY7qJO38+qei5
         nnYUANTZvtyCeaqp/ZeUVfUoFCZPJDRJfVimc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797963695; x=1798568495;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0tH5PtVwi5YhWcXA9xG8uLYpBxJeqLBM/Pvs2v75MKI=;
        b=uv7GevjxD9Q3TIIg8VUMGJvJUINsLrOI4/oKsoCFKEiBzYouJ/9NwLFUiq3L9NuX+g
         LMdXUvI7VGdAL6H+aObcTtYb1ObvtO5d4/Sr4e93vsvEIgwdEHCnWyU5hkg319rVmo3Y
         gSjoJivO23xz5RDJHH0eGASbEC/vyZeCUsa7n2o8ITUl3qa/cttetSSW2/20CCRK21Eg
         bSPeSILmzjSjI2BqjWj7rW08Sb2BGoZJLb2KPW4kAVDuVtyU+uPpnD8v/XygxENbTeCl
         xo6ZA1yXimmxM6H0WY4zyC1LCTsjHu6HdA5AhqUpytrMVJ3Tu3uduBEJ1xcAZmZ31rZD
         4CMA==
X-Forwarded-Encrypted: i=1; AL+hErFWkMkmIEk+/upMGb1g1fYZa8LHsFj0OY6hrn/lNplc0kK5z1l/+eNHiA8BOGIoN9bS8oywxYA=@lists.linux.dev
X-Gm-Message-State: AB4q+uEd97i7ZtajGWCeTRU4vW7EzP0T9pVMKlALPZbQW5KIjuIB/sWk
	q6cg/8iifY+67AcjF8xnGsEQJ9/xy5EhLyyyMXTQhQrE4tkcBBBDH/5uWZFZKfgk9m7dNheI72V
	dwUjvGZk=
X-Gm-Gg: AZFdTZd0+g46bdosmtgpXP38jXJgWbF0CF6rFC3sZQcwZ8CFgLHO9nLCx7yq2anbYKe
	0jfwlpezfbBkgYBo5aHEqjPPGpqbzu2A4I1q3yVYOGm9+vUpWg8EnK5LL6+D9Laa+oJVkiWOClP
	wlyqZbWYjnIiEBRQhHXCb1uKp/CJrnjnrcDJ9uMeZwbuQpzJibmkquwQ8BR/92x00kpcuQmODvp
	KoZ0ib1H2GjhxUFkz4LmHSHpZ5ZtMbZbtbOuNCdQ/YUzXXoA4TE251nj2FymE1fa7FvhBOycas/
	+ahA/LfnKQSe5z57xZs1pYftM3MAs5KxdYIbypAwC4iz0LtKdmfyBGOtPtd5jnm4Di/vzRC2Cb1
	40IOdiW15sBP82A12pA0g1oWJj6E5FTEf0rg1QvT+H4KmQKp53FW0wEIEVsiOUcztLNmmV5znsT
	rp3M+r9z9/0DDEO9Wzrm4Asu1l507rUH7FAsjgHVhhTNygZ3iYyvTTHUmS1mZnwx1+E9PZfSnQM
	8gR23g4GOG/HxPZXo96ibImRexYzjg77Z2qhj1gcPmCQTNyXGYheq/Zr3tq4Bt5N4fCerUyq7Sf
	IuFZ9OKT7fU08+PeiT9LMRZRA+kuL2lXr3xGgWg2pllVZXDj4ml25WR8FYCcQYBUZgsHja8nmA/
	Ie/QWRi6h6nJOYwSrE/udd+OV
X-Received: by 2002:a17:907:968f:b0:c59:a384:f0cc with SMTP id a640c23a62f3a-c59e13544e2mr301295766b.22.1797963694831;
        Tue, 22 Dec 2026 10:21:34 -0800 (PST)
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com. [209.85.218.52])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d15ff4d300sm1656600a12.32.2026.12.22.10.21.33
        for <printk@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 10:21:34 -0800 (PST)
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c56bf0629c1so235897266b.1
        for <printk@lists.linux.dev>; Tue, 22 Dec 2026 10:21:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHHXw5ShmUg0ayIS1Nqlg1TNL9SyORVYyRP4irx3kwW95n7CBdu/Sq/DLRryq8njlIydx9uVKg=@lists.linux.dev
X-Received: by 2002:a17:907:7d11:b0:c55:96c1:b1ec with SMTP id
 a640c23a62f3a-c59e12c22b5mr287653166b.16.1797963693341; Tue, 22 Dec 2026
 10:21:33 -0800 (PST)
X-Mailing-List: printk@lists.linux.dev
List-Id: <printk.lists.linux.dev>
List-Post: <mailto:printk@lists.linux.dev>
List-Help: <mailto:printk+help@lists.linux.dev>
List-Subscribe: <mailto:printk+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:printk+unsubscribe@lists.linux.dev>
List-Owner: <mailto:printk+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <ayqzfj2Z0jcme4Y4@pathway.suse.cz>
In-Reply-To: <ayqzfj2Z0jcme4Y4@pathway.suse.cz>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Tue, 22 Dec 2026 10:21:16 -0800
X-Gmail-Original-Message-ID: <CAHk-=wgOs=mO_zSA3PH9sgFwh1jmw=Xn=wkjOpd=R3o0=d6jtA@mail.gmail.com>
X-Gm-Features: Aa3M54otkJm7iQX2jhverUYGj84-UteTAZ_DhJ3sbvITdk7CA-UWwwClQ0KlEw4
Message-ID: <CAHk-=wgOs=mO_zSA3PH9sgFwh1jmw=Xn=wkjOpd=R3o0=d6jtA@mail.gmail.com>
Subject: Re: [GIT PULL] printk for 7.5
To: Petr Mladek <pmladek@suse.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: John Ogness <john.ogness@linutronix.de>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Rasmus Villemoes <linux@rasmusvillemoes.dk>, Peter Zijlstra <peterz@infradead.org>, printk@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 22 Dec 2026 at 09:29, Petr Mladek <pmladek@suse.com> wrote:
>
> - Print hashed pointers when symbol names can't be found

This seems broken.

There's a reason we print symbols as hex: not doing it breask oops reports.

The whole - and pretty much only - point of '%pS' and friends is for
debugging. No normal messages should have them. So trying to hash them
looks like complete bogosity to me.

I'm dropping this pull request as nonsense until further explanation.

             Linus
