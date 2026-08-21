import discord
from discord.ext import commands
import subprocess

def get_port(world):
    with open(f"/home/a3zal/worlds/{world}/server.properties") as f:
        for line in f:
            if line.startswith("server-port="):
                return line.strip().split("=")[1]
    return "?"

TOKEN = "Ommitted for System Security"

intents = discord.Intents.default()
intents.message_content = True

bot = commands.Bot(command_prefix="!", intents=intents)

@bot.event
async def on_ready():
    print(f"Bot is online! Logged in as {bot.user}")


@bot.command()
async def ping(ctx):
    await ctx.send("pong")

@bot.command()
async def start(ctx, world=None):
   if world is None:
      await ctx.send("Please Specify a World Name!")
      return
   subprocess.run(["/home/a3zal/start.sh", world])

@bot.command()
async def backup(ctx, world=None):
   if world is None:
      await ctx.send("Please Specify a World Name!")
      return
   subprocess.run(["/home/a3zal/backup.sh", world])

@bot.command()
async def stop(ctx, world=None):
   if world is None:
      await ctx.send("Please Specify a World Name!")
      return
   subprocess.run(["/home/a3zal/stop.sh", world])

@bot.command()
async def create(ctx, world=None):
   if world is None:
      await ctx.send("Please Specify a World Name!")
      return
   subprocess.run(["/home/a3zal/create.sh", world])

@bot.command()
async def ip(ctx):
    public_ip = subprocess.run(["curl", "-s", "https://api.ipify.org"], capture_output=True, text=True).stdout

    result = subprocess.run(["screen", "-list"], capture_output=True, text=True)
    worlds = []
    for line in result.stdout.splitlines():
        if "." in line and "(" in line:
            worlds.append(line.split(".")[1].split()[0])

    if not worlds:
        await ctx.send("No worlds are currently running.")
        return

    message = f"Server IP: {public_ip}\n"
    for world in worlds:
        port = get_port(world)
        message += f"{world}: {port}\n"
    await ctx.send(message)

# Start Bot
bot.run(TOKEN)
