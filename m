Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797632722;
	b=SJ/dWvM3F2oiKOeVsnxCp6FpFLgKNEotmU/Lyox3Da0kViRllUd1o/hHmDCxX71xnrv/
	 Lm5rw0qnA3ahW0VfvAbJPXqvoSHx5FhEiiJA4Ee8PC/N++A5FS37CYwqE8uJ+ML1j3RV2
	 pdWLBbaeMR1nZVRZzlT9pOklnXE9ma2tc6lEKQycCtZhkJuolmqnr8TODcUCgJUJ0ZjJ+
	 nNx4PexxYhCxqbNZrPJyDrZag7dtXzBM+RSbFwpiEwLj+qxmEVh3rWJckNVvKZPnuh3fa
	 N+RsuqVkwQHkjuMl3xodPV5WNZCRspvyl7SA0vPTj4xC3xlaiAUkuML00ccyOLoT32w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632722;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NaoEszIL81UsZrvxfpra3HYdnVBz/0APZ0OP4uTkQc4=;
	b=kdrZ0X0sDCf2pe14CP1bNcf9xMQ85UvbFlGkpzRt6g5xgTIa3aC7t9D7qhxQ4uMSe8MG
	 oDuhYiR+TNvfWR1ZOJYkJnBQyB+PSI+X8iWrL6+NyNj1Fv+ExP4U0j7W+gSk38tshQgA7
	 a4Yg53VmP6B3F0fPHwfoFXFrYTWpAMsc3QRziEd1sz28bg+ENj5emDPYnSxm0fn/3ZMmJ
	 prvrdmkMUDth+8ZJ+N4PBOB9pH+t7ZCCPfSGkKGehFpjOLJsISFjHm6/hYY/9CbmJojv8
	 2mA33urZu3SpK1/5nzgdH/KzjhPTQ7xCeweLM9c7B4CkTmUqlSTUmKtFhTxzM536kGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yKjd8WxF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C474606A32F
	for <printk@lists.linux.dev>; Fri, 18 Dec 2026 22:25:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C474606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yKjd8WxF
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-6f42722a10cso162941eaf.2
        for <printk@lists.linux.dev>; Fri, 18 Dec 2026 14:25:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797632721; cv=none;
        d=google.com; s=arc-20260327;
        b=GSirT0uJ4I7GIhauSqj9rKeN2YsGfLOYI64E5ftFTp6012qOHlarpYRzNAGpCPiBwQ
         vmrDGhxazC5a8va/npy+RV0gXWk6IOV6FVZbAVYp49ipT1Nh2zWJ6GctSUpwjzVZxfrc
         F/UF0z0bIJ15I3m75BhoYLEpMI5d5t2w0HdIsYf7Pu/IIECSRK82Xjfgz1f39ntA58As
         S4Y3vAPEFJi5jWdBcbCynlcFiHT+Zl7FVZORHPKofVy5N04TnJXO6QerSWWDdRBoOgU1
         rCPNILUab6zpIkgmDoD1e9teAk2dbv9dUjDcS51KhYtaDxfyQzauO8Lh0Ril6gpOGAkG
         st2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NaoEszIL81UsZrvxfpra3HYdnVBz/0APZ0OP4uTkQc4=;
        fh=z4MdRl8WfD2/8BvmY7Z5BzNuYp6yl6SZzDMiBIDI0Eg=;
        b=ahCWscIlk+rrBoZHsgw3J2fm3T1pUsj4PVsSjeIRGksXocG0Luv0eKisgUntem3so/
         En1n+4w17jd71YkKhGEFmZIALgc4OWz1DfQtY8lU6+iIDBEmyrKJsQNI/y1LYpt2valV
         b3EXd9crCSPPe6w0SKzJ3cuz2JEiCUnoohQFi4XJ+eT/EJfY9K4xq9NstC60h9NJTIqN
         wkSyTYKvo+hQrapaOI6YxZjyNSmemrg3e3+jRmdQH9RyDVgKotOJW/PCxKlKFvPG8lCY
         9V67uM15DeL6WcqSRSDsMsqvQk8j2X6T1qZv1hV6WtG/XxYlnBsV5Z/lUoMiFvNHikZZ
         nIxA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797632721; x=1798237521; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NaoEszIL81UsZrvxfpra3HYdnVBz/0APZ0OP4uTkQc4=;
        b=yKjd8WxF6uj7e1iN54+hJrCbyHRiKE/Kx6mr13yr1hXokrjnYiLEZQjcWWDv13Wy1C
         VZvzxotphJ6onsmc2g41WOoXEG9cQjVBixkcj06LsBoRPeoafPTsId7TtA3oZfGrvUUw
         pI93XNEzpazQTaPjf6waYe2Z/NUSaB8uUFst6Vtmpdhi2SCHEwgfajjeHFQ8wL64DMS4
         Rp20iv2hykx77jf0UrJy2XKj0NWG3gAXxoE8ozmIKt7OWZuA8DwEmGv/Unwa0js0Ce/a
         9/41738+6Dqj63+AgWSAGMeFsrvd2Ivv1BWVO7gQI7if/9P21eZQBnZfQuCYtkWy/FFu
         69hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797632721; x=1798237521;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NaoEszIL81UsZrvxfpra3HYdnVBz/0APZ0OP4uTkQc4=;
        b=s3dVtHTWef6cjNhHwRm8kGrlNeSuxRramSngCKqPROrS3GZl0QPQeYBhPsasV/bm5j
         5+5IEaegGeo8rnAl9ZKhfY8SKvBVOuOo67NmmQQzWKwnaGDm28QTFqLRQbFzyTtnuWOa
         yT316ys5tx2lHPXhVGfyvxORr1EL7HrGuuBsnRK6OipGSX8q22hv639ZKe+B3zF+WE8B
         +2tJNYKgjUM0cTYkXr+dG7XKqNRLO5/mlgNC5Brg8TzlK4OLr1JRK5lMXe1qfVvyCeH1
         ChTgh4uM0XyUa9Jw5JqoZ3XA43p9uyvcG9IqLkEBt19Gz/t/DgYJOAt4Omr6MTp41Ff5
         o4ZA==
X-Forwarded-Encrypted: i=1; AL+hErGeQBZ4nhrJGkcG4w8Urtir8M/2LTGM6t761icPS/qOiY6of823kLexxo2ufiY+KblrI9PSTjQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uGl9GSMs2S+4RaRaUBzC4Qs0pKqGs2ZfkKkDNA/yzKYzh1S06z6
	LvBlJu3hBS8Re3XPcMOz9pY5JpsFI7tDf26UyUZ1K2E9K5MmhoauMI/O93DDWcckRThJED0rsVg
	uUrCfEnFtjizsod3CEQLllK4Ls9hUBEk=
X-Gm-Gg: AZFdTZeCVknSwfDlv2zdO49hz+cnZvBqtbszE1WjSnBzJo0xpWR2T06Kf2D5oO98dpf
	8aDBSXPmx2BlNeONdfi9mYSq5bMoUyfTQeFVuyjtZ5eKZqzErud2W3Xl1NSbFB6UGLST7xHrQ/M
	Fy/eXpLkXdkXiCUDCdE/qYFIoLcEBXmSSNFFVlNYD/+ESwjFteF6q2joBk7JZojDcDSzhmieTnd
	81wDOJlOhmRaMp7597ciJJVcqhePJXqTon/9UN63tdi3hWCad3HhbK/ynwtIdg+1jd1eeBF3x+5
	ZvdSEUxeU051zgK0PL5CxxgkjS2pHAhlgHRbGJCMQsg+L7ULqK+IcUER/+6jWQfyr9rAB+DuOaK
	PAjHus/dKNEJBRW8FRlW/xe5ylJv6zok1tpFQ1S9a2Dz/QtzOFa1rRDgyHQbp5Za4JOivfI/XUA
	WNxVRp59l9Gml401Yr/fs=
X-Received: by 2002:a05:6808:4c04:b0:567:de70:d493 with SMTP id
 5614622812f47-58542b0f978mr155930b6e.5.1797632721374; Fri, 18 Dec 2026
 14:25:21 -0800 (PST)
X-Mailing-List: printk@lists.linux.dev
List-Id: <printk.lists.linux.dev>
List-Post: <mailto:printk@lists.linux.dev>
List-Help: <mailto:printk+help@lists.linux.dev>
List-Subscribe: <mailto:printk+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:printk+unsubscribe@lists.linux.dev>
List-Owner: <mailto:printk+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <cover.1797363782.git.chris@chrisdown.name> <a804b138861822123456f462451096d3edf69e97.1797363782.git.chris@chrisdown.name>
In-Reply-To: <a804b138861822123456f462451096d3edf69e97.1797363782.git.chris@chrisdown.name>
From: Gustavo Luiz Duarte <gustavold@gmail.com>
Date: Fri, 18 Dec 2026 19:25:09 -0300
X-Gm-Features: Aa3M54pgFQZEQhcuMmnpJfFFDlSUxv4K2YxG-e7LzMrcgIiFqMAH072b9ymy5mA
Message-ID: <CAGSyskWYsHavC+328Xn8XJCgPb-3qxrBR8e_a7NdTvgYwe40CQ@mail.gmail.com>
Subject: Re: [PATCH net-next v3 4/4] selftests: netconsole: check that targets
 get distinct console names
To: Chris Down <chris@chrisdown.name>
Cc: Breno Leitao <leitao@debian.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan <shuah@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Simon Horman <horms@kernel.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-kselftest@vger.kernel.org, 
	netdev@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, pmladek@suse.com, john.ogness@linutronix.de, 
	printk@lists.linux.dev, kernel-team@meta.com, 
	Andy Shevchenko <andriy.shevchenko@intel.com>, sashiko-bot@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 4:44=E2=80=AFPM Chris Down <chris@chrisdown.name> w=
rote:
>
> Add a test which enables two targets whose names start with the same
> seven characters, reads the console_name of each and checks that
> /proc/consoles lists that console exactly once.
>
> It fails with the first patch of this series reverted, when the
> console is still called netcons_<target name>:
>
>     # ./netcons_console_name.sh
>     FAIL: /proc/consoles lists console netcons_q3GAf8B0 of target q3GAf8B=
_alpha 2 times
>
> Signed-off-by: Chris Down <chris@chrisdown.name>

Reviewed-by: Gustavo Luiz Duarte <gustavold@gmail.com>
