package game.modules.chat.msgInfo
{
   import game.clientTrace;
   
   public function getChannelNameByID(param1:uint) : String
   {
      switch(param1)
      {
         case 1:
            return ChannelLib.CHANNEL_WORLD;
         case 2:
            return ChannelLib.CHANNEL_SYSTEM;
         case 3:
            return ChannelLib.CHANNEL_GUILD;
         case 4:
            return ChannelLib.CHANNEL_GROUP;
         case 5:
            return ChannelLib.CHANNEL_PRIVATE;
         case 6:
            return ChannelLib.HORN_BROADCAST;
         case 7:
            return ChannelLib.CHANNEL_CARDHORN;
         case 100:
            return ChannelLib.SYSTEM_BROADCAST;
         case 101:
         case 102:
         case 103:
         case 104:
            return ChannelLib.CHANNEL_CURRENT;
         case 10000:
            return ChannelLib.KINGPEAK_GROUP;
         case 10001:
            return ChannelLib.KINGPEAK_PIRVATE;
         default:
            clientTrace("ERROR  频道ID" + param1 + "不存在");
            return null;
      }
   }
}

