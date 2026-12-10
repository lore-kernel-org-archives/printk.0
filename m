Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901453;
	b=QUEoFfP4yyGdJa+aUCWAoen5ISxIxLSvdYcUdIKgWiZ2VV1ogSXTvApsvZf5D3IFpyjZ
	 BJMImwXRm70cM/NOJMlXsCcCHNsCp3UkC2d4HnoRXfr1CNTHicI2TCFE3BpjBTt8e380S
	 DllldP+y4TDhOuXK2UNFmB71Mk0splkYvUnEeuMCRvHmbdPLI93qHxBdrYt3BkRI5lAAk
	 p6kDjXotF/yH4B+h4TSKgvHuOmEJ22RzvhaRbnW+eRdmTQapSIajZkiIzXrpJzkASLtzi
	 1MBazevmAKx2r0om7SjMZaYskwWqqMCdHIFNTrVI7pxHa5wKJSv7y890HCaWK569kdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901453;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=PeCW4ugMZ+wLAmke3iU3Tvg2WOwwk36flH1LO++S7dA=;
	b=eQnJK2fB7hk8lIhoY8r8HybG7H6jbCOL+zTgukoI1Js2+PvWykyiszVYofr+6YX2tY8Q
	 dPcn1o7JecvsSRsIO79iPsXcDgBfO4GVcgaPtBQCY5prU3IjH0NyvEM5J3JmvMormO1Ll
	 8j/e/krTySTJjJNkZZvdMZz2ORKhWOd7eZt0nUFDg6q4ULpcPyKe6Pkr1tT/eZRbQsTx+
	 REjL/DvrDgE8qew5gkN2n9ahglPJpB0JSjSAuohvr9eqvJOA+88mwUrgxEiiHvKnjkcEH
	 tvA8paLepVrbyH8KCt59CKLCRbm7OQ9ZyKz7UMOZqwL4RD6dJt/IX/dgxVN34KlhM/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b="WFap/wZY";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDA53606A31A
	for <printk@lists.linux.dev>; Thu, 10 Dec 2026 11:17:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDA53606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=WFap/wZY
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so15078845e9.2
        for <printk@lists.linux.dev>; Thu, 10 Dec 2026 03:17:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796901451; x=1797506251; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PeCW4ugMZ+wLAmke3iU3Tvg2WOwwk36flH1LO++S7dA=;
        b=WFap/wZYISJGlhg8eK9pZB5Z1uDtNQbhEjbU6ijW0J6uOp3HK9ij2Fqm7jn3Zw7vxF
         u8djmO3/pCDfIEQshDbAEuxU1fSwzjqGPDuD13sj18MpBobC67diO5DfD3GrfmieKoYi
         cEwIIz5zR7KkkfyyevmWcfWH7Htl1q5SCO0Q0a/BQKIUjlwcV/BMBVKgR8AglistkNNq
         hzun6pW8HVD4Z3ybKPysLx4v4t89H5KYvgt+++gyG85i9D8VopvI1VoBOD3YGn7kwNfn
         jqgR86vdOFSsYGx+meyGRdobqEkKipl0RF64ZAjv1OjO0hg996lCHdvbnd+Izt0IYguM
         v+gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901451; x=1797506251;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PeCW4ugMZ+wLAmke3iU3Tvg2WOwwk36flH1LO++S7dA=;
        b=BlbqKb69E6desrfveqcfj4v4Kbgf7BgtJNle5jVVTNhoALuiPAZtLvRtojCXBnq23C
         7WKobApsQ44BsLxwyAKOYz11M/ZPpF/errtJTfK75XzdPd3kfCMhPdfdNj7iB6Tp5m1z
         lpNco18Z9yImDO+yg03pfr28v9mhLb6arXSyqF/Z6hr0r3nTb+GNPR/Q/ORl6Y+yDcLz
         9l/NAYR4hzCl3B2+4Bl7Fce5r2Z0pHr5JhzagIyJJx2GvLSz5Yv9ZPGsy7YXIqfrJ6JA
         kljeqyJyZA0Tm8M4x3FhVoG0Q5M3y6gjuwLXX7ptkUDj9CTL8RsNumDTOW2UwXfM+U7i
         zvJA==
X-Forwarded-Encrypted: i=1; AL+hErFejcjLSDpsF17Gg28RHMbFkQQTZaJtjYDAWO8cL+ceZQ9hXJQ9GBVVh0Gud1EYz0qWYHFOd9o=@lists.linux.dev
X-Gm-Message-State: APuU4Z+iUaTlz9KB7e1XYacGW21tuJm/Rv3+9yluTN3Hn0qyzBWsj+i0
	4z08/a1v7xfIk6zrIRcH4h3eRZuoSx+7e+dvfOMtHFy0hDQ+aUyqRFYah6/K2kj62pI=
X-Gm-Gg: AZFdTZcxODb/ljSvnq4dzeIN1x9W6lcoivmrSTT3alhBRQtmO6tJNjKg7wWS3CsANqV
	TrHcv41qqN+zky9mJ1ism/zs/QYa/ZFeGSg43JR3+fjyKEXz+x3TU6U/j7E7Nh0yKv+1rdyOq/q
	PBKNXZOlc501ZhPoYFG6V765+h3mz/b5M+8BaHApk0ca9qXMYsSgjszWSS84TgpwcHmP1dMr1ed
	i+GEL3mswuVbauvnLGfScvxvtftuUQx3ecFBO8WevO2DETVCdnqQk9JGHnAtQ1FX7XngfWOkVks
	y+Ai8KtMX2eRwqxTrPiXrxD8XKWDnd7ah/MeU+n1nqIeYLT8+52SRWZaFCeGz+kfTKUdZuItrf4
	zbmVauOKSNUOhN6dIhHAQ4W+M/N4jurY9qxzhJUhfzv/Wubzcci6utFCAJZKZ6TC5gMkTyW+Za6
	dA+We/sJfQWgS6dLwVCu5cHn0ByyYcy9zAFpx6p674stflTH29OLyLdztEdE5Yu7aQDK5iRkQ5j
	965/DSJX1Gr22ye+Z+2QXXxdVvdSb5qgRO4qVjmpn5FjtzdKZ1MpU27bSQWWLbu6/Gati78X20u
	gq29RinpCPZZcixU+ew2Lw==
X-Received: by 2002:a05:600c:a088:b0:4bb:6375:aa41 with SMTP id 5b1f17b1804b1-4bc0ed372d9mr104027285e9.27.1796901451167;
        Thu, 10 Dec 2026 03:17:31 -0800 (PST)
Received: from pathway ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b1db1fesm59462515e9.0.2026.12.10.03.17.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:17:30 -0800 (PST)
Date: Thu, 10 Dec 2026 12:17:28 +0100
From: Petr Mladek <pmladek@suse.com>
To: Safocl Stollmannovic <safocl88@gmail.com>
Cc: John Ogness <john.ogness@linutronix.de>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	linux-kernel@vger.kernel.org, printk@lists.linux.dev
Subject: Re: [PATCH v3 11/14] printk: fix duplicate extern declarations
Message-ID: <axqKSCgSGVP_X6ir@pathway>
References: <20261114165612.368785-1-safocl88@gmail.com>
 <20261114165612.368785-12-safocl88@gmail.com>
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
In-Reply-To: <20261114165612.368785-12-safocl88@gmail.com>

On Sat 2026-11-14 20:55:51, Safocl Stollmannovic wrote:
> Compiling a kernel module with a C++ compiler results in a "duplicate
> extern specifier" error.
> This occurs because the code contains `extern asmlinkage`, and `asmlinkage`
> expands to `extern C` when processed by a C++ compiler.
> Since the code already contains sections that respond to a C++ compiler,
> I believe it is a perfectly valid approach to gradually move toward a state
> where kernel modules can be compiled by a C++ compiler without any issues.
> The `extern` specifier must be removed.
> 
> Link: https://bugzilla.kernel.org/show_bug.cgi?id=222257
> Signed-off-by: Safocl Stollmannovic <safocl88@gmail.com>

JFYI, this patch has been committed into printk/linux.git,
branch for-7.5-trivial.

Best Regards,
Petr
