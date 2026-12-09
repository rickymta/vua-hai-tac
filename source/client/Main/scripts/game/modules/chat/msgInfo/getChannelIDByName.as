package game.modules.chat.msgInfo
{
   import game.clientTrace;
   
   public function getChannelIDByName(param1:String) : int
   {
      switch(param1)
      {
         case ChannelLib.CHANNEL_WORLD:
            return 1;
         case ChannelLib.CHANNEL_CURRENT:
            return 2;
         case ChannelLib.CHANNEL_GUILD:
            return 3;
         case ChannelLib.CHANNEL_GROUP:
            return 4;
         case ChannelLib.CHANNEL_PRIVATE:
            return 5;
         case ChannelLib.SYSTEM_BROADCAST:
            return 100;
         case ChannelLib.KINGPEAK_GROUP:
            return 10000;
         case ChannelLib.KINGPEAK_PIRVATE:
            return 10001;
         default:
            clientTrace("ERROR  频道" + param1 + "不存在");
            return -1;
      }
   }
}

