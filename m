Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797450279;
	b=inh2bsipmlZSD/Wn4j7kbjSOWcMi/vMskxDbqUaEKT38WF4RwB0VeZB3ifBa6x/T6Qdf
	 rEV7I5UsUFD2VjegGNr8/rOe69K6MigOQAupY2Q6MoA9VrfDsEeUp6W+AnFDGGeXGN/8p
	 DF60OAd7zLAlwMDLUl8JX6HGTZxQmah8bCXBeILi9r4+qt5qjzujriM2mT7SZ1xdDTICl
	 7wDXWpqA16hFphBx8XMohuLJtzPphyFUq0mDIyzLP78tSFLW8ZmBKCG80aRPZcAX1fRGc
	 Hw+p03r2YD81qI49eYuf/M/vrBZ59/xPqIofS38p/FviIliM9vElSeVy8ZZpgdAvejQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797450279;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SsMBYKulQbpifHS+n71kbZZo7IL6vWijI0MoITsb48M=;
	b=OUFZ91PxBtlsIhCZSjgPvikVkXIRaPyen43QdMFPqSVvcPsVajaOaOhimFr42x3qdBAM
	 0PK932duY9EdISAFfxkIi+kUpupqCVIOulZmhzsBowsT/MDvzxsftd9m1QkS22PYvf3RO
	 VoU2uJh2Qnom8KvrkftZ83FT3SwQMDuZZiKWdfNtFG+yp53iPzFUvfJjoHfHySXfnAe0X
	 lU1xaLiV4LYzsrpJVg8bSzvWqp1yjOF9y8ftbf39PdPVnNbtyeS93N99QA6IGC8C1sKXq
	 YfpvBIazASbNJGHK9oEHLBSwntRo8RtSFMYDlY2yVO8MYC2SUbCiOh/pfFOJbovFIpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RDk4ZGGy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA04C606A31D
	for <printk@lists.linux.dev>; Wed, 16 Dec 2026 19:44:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RDk4ZGGy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA0751F00936;
	Wed, 16 Dec 2026 19:44:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797450279;
	bh=SsMBYKulQbpifHS+n71kbZZo7IL6vWijI0MoITsb48M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RDk4ZGGyM8a4tLmOk0/aJ+JK2dKwMmOwLFy426JRICJCjRgFhj+2KXxSJbq5kxFZq
	 bNvg8yUrCayoHnH8qR0n9gNADzDA14b6jVlZrcbp5nS1/UI6mIlhgMg1GXNGyn7ZeJ
	 6c54sVQX4NpAO4cuCf6KwzEQaqQGCsa/nUxBZXgacIMymOX7H91jokoQ6+CxsuGiM2
	 Lqd5HNUB6NN1BmQ1a9B3+SyLJMo4xDyIxcBiYQKp8w2V+UnnIfDxbGajRrjSR+UJXW
	 jm1GpzTTc+2XQD3mHCSYS2s/kNjvbETEhJ0POk09pVtzjYTYJy61egT3r5AxxDTn3L
	 9ZuAo3GfBaFqQ==
Message-ID: <sashiko-outbox-273759@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v3 4/4] selftests: netconsole: check that
 targets get distinct console names
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Down" <chris@chrisdown.name>, "Breno Leitao" <leitao@debian.org>, "Andrew
 Lunn" <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, "Willem de Bruijn" <willemb@google.com>, "Jonathan
 Corbet" <corbet@lwn.net>
Cc: "Shuah Khan" <shuah@kernel.org>, "Shuah Khan" <skhan@linuxfoundation.org>, "Gustavo
 Luiz Duarte" <gustavold@gmail.com>, "Simon Horman" <horms@kernel.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, pmladek@suse.com, john.ogness@linutronix.de, printk@lists.linux.dev, kernel-team@meta.com, "Andy
 Shevchenko" <andriy.shevchenko@intel.com>
In-Reply-To: <a804b138861822123456f462451096d3edf69e97.1797363782.git.chris@chrisdown.name>
References: <cover.1797363782.git.chris@chrisdown.name>
 <a804b138861822123456f462451096d3edf69e97.1797363782.git.chris@chrisdown.name>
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
Date: Wed, 16 Dec 2026 19:44:38 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] selftests: netconsole: missing existence check for console_name
  attribute
- [Low] selftests: netconsole: missing distinctness check between target
  console names
--

commit 280eba77786969f61e984678baa76ebe11f775ec
Author: Chris Down <chris@chrisdown.name>

selftests: netconsole: check that targets get distinct console names

This commit adds a netconsole selftest that creates two dynamic targets
sharing a seven-character prefix and checks that each target's console_name
appears once in /proc/consoles.

> diff --git a/tools/testing/selftests/drivers/net/netconsole/netcons_conso=
le_name.sh b/tools/testing/selftests/drivers/net/netconsole/netcons_console=
_name.sh
> new file mode 100755
> index 0000000000000..ce6bff4d54619
> --- /dev/null
> +++ b/tools/testing/selftests/drivers/net/netconsole/netcons_console_name=
.sh
> @@ -0,0 +1,54 @@

[ ... ]

> +# /proc/consoles starts each line with the name and the index of a conso=
le
> +for T in "${TARGETS[@]}"
> +do
> +	NAME=3D$(cat "${NETCONS_CONFIGFS}/${T}/console_name")

[Severity: Low]
Should this check that ${NETCONS_CONFIGFS}/${T}/console_name exists before
reading it?

With set -euo pipefail, running on an older kernel without the console_name
attribute makes cat fail the test instead of skipping.  Checking for the
file and exiting with ksft_skip and a message, as netcons_sysdata.sh does
for newer configfs attributes, would follow kselftest policy.

> +	NR_CONSOLES=3D$(awk -v con=3D"${NAME}" '$1 =3D=3D con' /proc/consoles |=
 wc -l)
> +
> +	if [ "${NR_CONSOLES}" -ne 1 ]
> +	then
> +		echo "FAIL: /proc/consoles lists console ${NAME} of target ${T}" \
> +			"${NR_CONSOLES} times" >&2
> +		exit "${ksft_fail}"
> +	fi
> +done

[Severity: Low]
Does this loop also need to check that the two targets actually got
different console_name values?

Each iteration only checks that the target's console_name appears once in
/proc/consoles.  If both targets reported the same name while
/proc/consoles listed it once (for example if console_name_show() returned
a shared name), the test would still pass.

Recording the seen console names and failing on a duplicate would verify
distinctness directly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797363782.gi=
t.chris@chrisdown.name?part=3D4
