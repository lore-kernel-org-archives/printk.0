Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797632672;
	b=Qp6gGaRPZBVTApT+9mwxddyEMmKWvVQdDriq/n/D/acdsqi8Yp79A3XQZWNPUwRApvJH
	 cRl6RHCHQN1NGyEg8DCJArOqfpaVZVJPwYUtY9cB78jsYrUWs2L5DczXv3xu0epZ6q5Xd
	 jMMct6jk+n8EXDPHj2PhQvMBVzY9x7JNoaizn2/hEB1J1F7xOMsbg5YXV0ahD/VnooIv5
	 3KufYhYdsR62j5kEccTNQxPwmuZwi8Hk5MU/yMDAd9zjAzivgfer/o9XoUlH55+MsrHJo
	 EaSMM8wJxWSxiEbJg5M8f24I92hdqnYO9/TIYLltHVLVk6MviBQvAuwAn+eTxv0QHsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=aGQs8joaCTuggu+uRqTnMHibgiJbu+tX12TwpS6cD7o=;
	b=pfrVO4jl0n8iPswHrhFvpdiHUsfo+06QbHNDeIp2ud58yOovhyomP6VRjzPF6Adwsovu
	 n5snqgbIUxNOFlJS3gdajKTVQqixJIJBD1mrwO6oe9KyWp+ViiAwAg7KKjX9z0n+PtMIV
	 m9u5zYvOvvGcqNyzC2xYOH3Spyfo7c/EiMj0hFmEOm6E46R+quP5318+7mk3U8ZJTfcHA
	 +sCb4IlCHXm3i67HeRs3k66jWSk5GBxKYIK14WXLRG0yQZT/0sL952EHpgTU27PDs+OSD
	 fknsH70N/2gxuaBDNKhG/JVyFX38MV2zbOIyFQHdSs3cOcKc394VWM0zXG9HSKJlm3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Z/ua6q/w";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7AF5606A32E
	for <printk@lists.linux.dev>; Fri, 18 Dec 2026 22:24:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7AF5606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z/ua6q/w
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-71dfb31eea0so302298eaf.3
        for <printk@lists.linux.dev>; Fri, 18 Dec 2026 14:24:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797632671; cv=none;
        d=google.com; s=arc-20260327;
        b=OKiZGDywN9obgU7hE3weMGs/XV5JtPxtkmaKRrb/jcbvN1E5+Jshm7HFE81h6GZ9wB
         q3/KNkqEX/XrINV5ZWfVzKOauJ1phFXggv23IcF/vLKbw66BlBrFAiB63WU2eLKuYSPA
         z8yQ1/L8MRrz2Siyc1PoYcoYET/CJ9GzURRB3lRo5pYX6GDW7c25MlBYHMS+rFRM2dcA
         goLeC44iA2lU4Ar+kRgt1pBddMmzcC1ds+TK/aHGRJokVsrx1/NGaJEy+U1Z2aVrWAJ+
         las/upl6ycWJIXokXl7dKSJDZvOTfwbiD4xFM6VoRRZwrBSJ5DRSQAfnmjZ8SjNQbKLs
         OLsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=aGQs8joaCTuggu+uRqTnMHibgiJbu+tX12TwpS6cD7o=;
        fh=qt0aZckEMNE+1e4lP8p2BbzrIE7w1sWqFrFqnN0TBJQ=;
        b=roUD/8fcOFm67nKkXv6X7yoS+GqXzC6BspYVo4ORwJVZYy4/QAfFJcwFq/+yCYrhAI
         LJ2BHSMIVKxWMhbMIJhwEOUw7nhMf7orIqg/4wjoQ/fw13kyL7plfEKL4IDSk+LQNsTM
         WzBwnlqt3OzJyxL9m7UWBhIvUHCYeINRgOa4ghlzY0u5uWV2C8GTyav+IIeYVBl6dZSe
         RKbwQzRakUiPPlsBBx8J4vCQvY9YvqD+tZ8ab/TCIkDgihJGzrQpqGvtWlvI/6k+we3p
         4fDSyEWowwODPUn7CPgnPS5N+a6gmmnqdvv0ws+ZyaK/tlMqrXwBK26pqwYc+waGwk0U
         m1KA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797632671; x=1798237471; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aGQs8joaCTuggu+uRqTnMHibgiJbu+tX12TwpS6cD7o=;
        b=Z/ua6q/wJ5yCDNe3WXgtCNvwIUF/FnVXo36nIDqK4l1PKIja5O+Xbbm5prDx2/q0zK
         yIm5k7fPRUgIZOnf+udxrHnQZkwZBvGZSkPjo6jwMXm//or7FwKMwKQtsgCGvRhJZips
         y/BRGNnX3+XoKhuZExvZrT5PPXi2jsEeJI882f4KRuzvWgjNddCGA7/mYikFEDrTqV/x
         KQV+rvC5tzQOOS/bOaFarem6jl8JGd0cElNlSo/i9a1cTZcnB0uLQvoXgoy+Kfo726wc
         c7ok72AA+TFHm9YNe9C6TdjRnZLkuVTmjsnzHnc//LlfihkcM1xOi/52rmWdC9mqeCzY
         Q/ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797632671; x=1798237471;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aGQs8joaCTuggu+uRqTnMHibgiJbu+tX12TwpS6cD7o=;
        b=eSK8HkpxZwI7HqGWyDlmXFa6PCQ2pTKKD+pjfmR8ovDpsXBd2wcK1mtmHByqm7piDC
         XzghGQf87NBTKbsOqD8CtH+b5l4gDB+TyB4RShE9aKz3tMXOTY1scgypwRZ7elY7DN5I
         yNZJLrBuXZ1YinB4TchlJDGZm+Lg6vsrKZ7zrljl7khW9k/dbMMbmyItqiIH8WLfp9ra
         Eqduogw6ZJ8eHH1FjQwIfaalM2srmU3K2EW2cR5Jl7HQnd2ajF3lglkhUc4boBs2pSM+
         G1gYS62RZpDQeGlOwxzkZbdsnfaH0D6Kiwjz06xBbmJjFfvofF429HLP84DgVSj4chtM
         h/Vw==
X-Forwarded-Encrypted: i=1; AL+hErE86r5j0Y5GgRc/LNVZy3IRX1pKLF/zW7V+UXlYitih8BSraAdadDsXqlIHVSQXtQ9+ix/oRKM=@lists.linux.dev
X-Gm-Message-State: AB4q+uHxYDLQkcHvIhJoYulDfPhaEiI4rChM8HD6slhOCTZtZnvPrn2a
	Un8OH+YoO01jh3UqBqzUBg93i/kVrRHXriCHroD8Hs8aftqvfABNMpXZexKVBLUufbhxZW21532
	QaJg93gKELe9lu5qPsQPdpIT1yWLi338=
X-Gm-Gg: AZFdTZc5em5h7Hr1ROJ3m+z4zDi55rr1e510LCmD4w5qIy2rDOMjl8P3gsbMkt9qjus
	WdzK0joS3cZVEedHCP5clLGxE+LtqD/COHRzAOk7EXVTNffbWYMb10JP7lv6OAmgglT9sPzoxyX
	bgAbmvFhsM/Vj5jtrYoQxekpesV0TRaNtDEDgMdtkto1Q1CNa6GiEc+TqWVSqYS/bjR0MysL1+z
	Hu+oH66iTHBYmL/ao8b6Wi6kDQR6958oUFomPBfv4/3Qf2dzUT9sqLjj4urcerIhQ2auQJVg0q6
	6+mkehnSAVmj3pPKSXCnHu4LUigiVcetBh8WERy1aoaPvVka8pqGw53cqpbzN6UNTEsaR6FVvyc
	u6xIY4hvxWcPpcYaVGKiGqYvMiC/ENjqfgX7RqLS5yB33VbU9PWO4N2nlhS27EUpnm4Nx3musGA
	==
X-Received: by 2002:a05:6808:1a0d:b0:580:be1f:2812 with SMTP id
 5614622812f47-5853b40bd2amr234929b6e.0.1797632670847; Fri, 18 Dec 2026
 14:24:30 -0800 (PST)
X-Mailing-List: printk@lists.linux.dev
List-Id: <printk.lists.linux.dev>
List-Post: <mailto:printk@lists.linux.dev>
List-Help: <mailto:printk+help@lists.linux.dev>
List-Subscribe: <mailto:printk+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:printk+unsubscribe@lists.linux.dev>
List-Owner: <mailto:printk+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <cover.1797363782.git.chris@chrisdown.name> <9b72dfbf3f2482e0040b8a126ac51c8c0a522bab.1797363782.git.chris@chrisdown.name>
In-Reply-To: <9b72dfbf3f2482e0040b8a126ac51c8c0a522bab.1797363782.git.chris@chrisdown.name>
From: Gustavo Luiz Duarte <gustavold@gmail.com>
Date: Fri, 18 Dec 2026 19:24:18 -0300
X-Gm-Features: Aa3M54qVUkiIefgfVfoi90Dd1kXct0ulVmDJyYB4UqXsbVjyy74o9ZQQDo4PdMA
Message-ID: <CAGSyskWXpoKzAR_cSixf2yeGY+mrEgB_JV-qb+c9JqKJ7wvSag@mail.gmail.com>
Subject: Re: [PATCH net-next v3 3/4] docs: netconsole: document console_name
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
> Say that each target has a console of its own, called netcons_<index>,
> and list console_name in the target parameter table as the way to find
> the console of a target.
>
> Signed-off-by: Chris Down <chris@chrisdown.name>

Reviewed-by: Gustavo Luiz Duarte <gustavold@gmail.com>
