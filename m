Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798047644;
	b=2t6mmOatU+vzmjEptj3+t06aWsYuIbbf1LCcZ/7KahWjkD8l7wF9+jd1CKuop8rr+b1b
	 LA7HjwOOU91Bsa7+ooLxh3oYWO592IUaJdTBhq/XeL+hKIARVrz/byELgyUCp5hEVvkmI
	 uN6TvqJTtHpJBe5MpF2exmEp/ojlrA4Dqx7Om+hUvPHlEeSaJp6BbzYTIa3Od2cWx7nVh
	 hj1PdRMNhatIJ6t7TzhuV+C6KHdf/qsv6zOZHUk9ev7dY0z9MqWGiRCP3XAph5dmIzI9N
	 rxbU+DSepo+1QjAYEgvUZokAwswLICgHWZnjmVnwZA6aMn9EDKnRaZlthrT9WI54AUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798047644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=HQXXFrThmZxliD8IOsaPNsWif7D6E1vBWEpWpZOdIC4=;
	b=HxNJiXWFtokdyBW8Ru4dWD21qPx42TIxeFlj0kvZ/Ru5Z4Ji0AKpfrD4o2l8dx+lLic0
	 Njbc1fPhk/XoVZfXJXDkr/dzgaWFtj4BmTPn/d0WW7VUdlk4Egdw3kyW7xwAWk/j/npKU
	 30dME2bV14I36fVCJRL8uku2yiPbfITo2Gsx4ovNu1BRJQxA8YUmXt0gdkUUuGZ6BuR8C
	 I5ricraGIm7ASQHT97KOyHp6feK7IGSnJz1ET2jxszavB+ytc9gFp5hKz9jSXVdG4G848
	 Bn2rzjkKMrxVsvHtn0KLJOaD1mrPss8ZpoPejokDfybtwhXoTOvHd+9aOa7ZSJzeiiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=IdvEjx8A;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4332E606A31A
	for <printk@lists.linux.dev>; Wed, 23 Dec 2026 17:40:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4332E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=IdvEjx8A
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so1596445f8f.0
        for <printk@lists.linux.dev>; Wed, 23 Dec 2026 09:40:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798047642; x=1798652442; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HQXXFrThmZxliD8IOsaPNsWif7D6E1vBWEpWpZOdIC4=;
        b=IdvEjx8ADFFtBBnzCsdB3G0wCz6rTHjB4UeLQ3AQOPmh9HXiIEJ0Kf//CDAJENCW7Y
         VOpig4UaapBjX0tJVXqUq1HDQE0NvOvSH4ZazufhNxKvWhlAsS7SkldjMP28faeeOIEo
         vhQoI1twC/uvmNR7bZnE+V1Sj9fZU006uCSEfYDFqcDAhkiQdZwHR8fQqgLotE9h5ygx
         wZbXkxWnCG46GBlNNSmOVrGl4ONncNJ4PM6C08s9S4Gs/7OZZtKldWGtaTFL2jRwbXjA
         TDBe+NCcAe7e3qQajy2y9hcjf+yuMkDQF36yDU4B9GEi+/0NIWuSpKpPHH4B+JKlr65H
         BCLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798047642; x=1798652442;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HQXXFrThmZxliD8IOsaPNsWif7D6E1vBWEpWpZOdIC4=;
        b=KfYkdHRAAtHt8qdamgDlfef4Sf0UnpV++C1csuuaoPQj1FwZ6Lr0JdZfNGK8dxEbh+
         v11JmpKSmtphwL/tF0E150GanVx7/e77c5ZXuua+NtqLGdU5ESCWgSySlfE5D35tJaJW
         1iBwVbeEHjcPIuZx0ghflwYsPNI1T3iN0pNOoEl2bzoxz6hilgNpsMY1lZptJa7K44FD
         lwj2LAtXbNCgfjO64YxWLcnB8e1k0vA5OecsTHtorMk0SK+L+8ReaWT9QWwuRSR6JKmO
         BivHLubmKCENz5WzDndsiq9jHT0sYCTO5mdDj8e3e4Mp+JbnOvT17hu602OcMDxuSITA
         vU/A==
X-Forwarded-Encrypted: i=1; AL+hErEmNR+eJAQwLAxZeUBxAVGUQ8s87NJRx9L1l+h6pXeVgd7KXt6KvnBlPCiXWrG4rpB1Tm4viv4=@lists.linux.dev
X-Gm-Message-State: AB4q+uHK45JFXNp0QYM36egqYvhQExFJgfsyZezEfLKYbc23CK5TfWHn
	mgzAOlANNMhYK5S98B6x5d4rPIPOlhwQu+rQCf5m3GH0ZiWeYh3UX0HkHERxz33IHjE=
X-Gm-Gg: AZFdTZdmoZPZWRBDIG/y/gx/ONa421Jw4CQUapDCdvTBVJW2ETi0TVPxwDru2C8BPeZ
	CgQKnlHFFwdQrhwop06crlEUMLhQpj6IjEfvyAk2aiaY0rMpe4zvW0gwXZfy7KKw63tGS5i4gGZ
	Joj/IBSV/z6Py/K7mdU7bDFNQTIlDQk+AoZ3nDLCSRQd2N9xU8hNrKZ+mfJz+Bh+didcfIHsu22
	xYQX0WVq+c5Xd+G+zNzSQmAcezcexHzwdmtFnWUmtXw2Zd17SKuliIfFcz0x+E4d5v8ICLDImil
	BVjQBbttMWGEjozmDmaPQ1lvN+urLmHG7G+IYMgWjgTqj+vj2WKCeKiuzuIMnnC/bmU+OgnUJhn
	D7+yisAToPufavCl/o0KDl58EItXr0lCYJXNlIXDnUw+33KuoK1G6Kybr7rS73wQYeWVq/QayrT
	E0m7c6mHEQMuxWz3+7UlZvJBA0YGD7loO6DwtxLp29N+78N98aNUdF2YIKDZ2e3FHImLE8dFVj/
	6BfSSF0CNpcrzHtJYVycDeS6gtCCQdzN8CM+CxFh9yJdW55PdObR8Dbmj0ZmidqA/Wzjf+qKClG
	CSFZ1/7CNU24gR03cRmv0LUN9SDU5pPtAUzejvHKDV8solMrAYu7IENVzAhX9fRAqseJte2EJw=
	=
X-Received: by 2002:a05:6000:4203:b0:4c9:3c6e:1a0e with SMTP id ffacd0b85a97d-4f00e1d8551mr10850851f8f.50.1798047642502;
        Wed, 23 Dec 2026 09:40:42 -0800 (PST)
Received: from pathway.suse.cz ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm27672497f8f.58.2026.12.23.09.40.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:40:42 -0800 (PST)
Date: Wed, 23 Dec 2026 18:40:39 +0100
From: Petr Mladek <pmladek@suse.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	John Ogness <john.ogness@linutronix.de>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Peter Zijlstra <peterz@infradead.org>, printk@lists.linux.dev,
	linux-kernel@vger.kernel.org, Kees Cook <kees@kernel.org>
Subject: Re: [GIT PULL] printk for 7.5
Message-ID: <aywHlyeD69f-XJBt@pathway.suse.cz>
References: <ayqzfj2Z0jcme4Y4@pathway.suse.cz>
 <CAHk-=wgOs=mO_zSA3PH9sgFwh1jmw=Xn=wkjOpd=R3o0=d6jtA@mail.gmail.com>
 <ayvkYvMHUaXayMX8@pathway.suse.cz>
 <CAHk-=wji=o8Sbx+JgFa+yjBAT+9uPttJFYE3OE9zvUW7hzrmnw@mail.gmail.com>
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
In-Reply-To: <CAHk-=wji=o8Sbx+JgFa+yjBAT+9uPttJFYE3OE9zvUW7hzrmnw@mail.gmail.com>

On Wed 2026-12-23 08:15:22, Linus Torvalds wrote:
> On Wed, 23 Dec 2026 at 07:13, Petr Mladek <pmladek@suse.com> wrote:
> >
> > In reality, I see '%pS' and frieds used at nearly 800 locations, see
> 
> That may be the case, but I am *not* willing to complketely break
> basic debugging infrastructure. No way.
> 
> > Note that the hashing still can be disabled by
> > "no_hash_pointers" or "hash_pointers=never" parameters.
> 
> Totally irrelevant.  By the time the oops happens, it's too late.
> 
> This is non-negotiable. Oops output DOES NOT GET HASHED.
> 
> Distros already limit visibility into dmesg etc and doing other stupid
> things, we're not making this even worse for some bogus reason that
> isn't even relevant.
> 
> KASLR is purely to make  remote attacks harder. Anybody who thinks
> KASLR is relevant on a local system is very mistaken.
> 
> This "hash pointers in error output" is pure security theater and it
> makes problems harder to debug.

I am going to create a pull request without these controversial
changes. Let's sort them separately the next year.

As I already wrote, I am not familiar with the various attack vectors.
I just think that it is not that black a white. We introduced the
hashed pointers for a reason and I think that the kernel logging
was one of them. I know that the read access is limited but
there might be ways around it, for example, sniffing a netconsole
commes to my mind.

IMHO, systems without CONFIG_KALLSYMS are a special category.
They might want to prevent printing addresses in non-critical
situations where "normal" systems show symbol names. At least
in some situations, e.g. via procfs or sysfs.

The other situation when an address does not point to a symbol is
questionable. The address is likely broken anyway so it need not
harm when it gets printed.

Let's revisit the idea the next year.

Best Regards,
Petr
