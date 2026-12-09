package spirit.mvc.proxy
{
   import flash.utils.Dictionary;
   import game.data.MainData;
   import game.data.group.HeroDetailData;
   import game.data.spirit.SpiritData;
   import game.data.spirit.SpiritManager;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class SpiritNetProxy extends Proxy
   {
      
      public static const NAME:String = "spirit.mvc.proxy.SpiritNetProxy";
      
      public function SpiritNetProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      public function equip(param1:String) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SPIRIT_EQUIP,this.equipHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SPIRIT_EQUIP,new SocketCallback(NetConst.RE_SPIRIT_EQUIP,[param1]),param1);
      }
      
      private function equipHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SPIRIT_EQUIP,this.equipHandler);
         if(param1.error == "ok")
         {
         }
      }
      
      public function unequip(param1:String) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SPIRIT_UNEQUIP,this.unequipHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SPIRIT_UNEQUIP,new SocketCallback(NetConst.RE_SPIRIT_UNEQUIP,[param1]),param1);
      }
      
      private function unequipHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SPIRIT_UNEQUIP,this.unequipHandler);
         if(param1.error == "ok")
         {
         }
      }
      
      public function normalAddExp(param1:int, param2:int, param3:int, param4:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SPIRIT_INFO_NORMALADDEXP,this.normalAddExpHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SPIRIT_INFO_NORMALADDEXP,new SocketCallback(NetConst.RE_SPIRIT_INFO_NORMALADDEXP,[param1,param2,param3,param4]),param1,param2,param3,param4);
      }
      
      private function normalAddExpHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SPIRIT_INFO_NORMALADDEXP,this.normalAddExpHandler);
         if(param1.data != false)
         {
            MainData.getInstance().spiritGroupData.updateProtoData(param1.data);
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = int(param1.callbackParames[3]);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("spirit.62"),_loc3_),
               "textFormat":TextFormatLib.format_verdana_0x00FF00_14px
            });
            sendNotification(NoticeConst.SC_SPIRIT_INFO_NORMALADDEXP,_loc2_.toString());
         }
      }
      
      public function normalOneKeyAddExp(param1:int, param2:int, param3:int, param4:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SPIRIT_INFO_NORMALADDEXP,this.normalOneKeyAddExpHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SPIRIT_INFO_NORMALADDEXP,new SocketCallback(NetConst.RE_SPIRIT_INFO_NORMALADDEXP,[param1,param2,param3,param4]),param1,param2,param3,param4);
      }
      
      private function normalOneKeyAddExpHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SPIRIT_INFO_NORMALADDEXP,this.normalOneKeyAddExpHandler);
         if(param1.data != false)
         {
            MainData.getInstance().spiritGroupData.updateProtoData(param1.data);
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = int(param1.callbackParames[3]);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("spirit.63"),_loc3_),
               "textFormat":TextFormatLib.format_verdana_0x00FF00_14px
            });
            sendNotification(NoticeConst.SC_SPIRIT_INFO_NORMALADDEXP,_loc2_.toString());
         }
      }
      
      public function goldAddExp(param1:int, param2:int, param3:int, param4:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SPIRIT_INFO_GOLDADDEXP,this.goldAddExpHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SPIRIT_INFO_GOLDADDEXP,new SocketCallback(NetConst.RE_SPIRIT_INFO_GOLDADDEXP,[param1,param2,param3,param4]),param1,param2,param3,param4);
      }
      
      private function goldAddExpHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SPIRIT_INFO_GOLDADDEXP,this.goldAddExpHandler);
         if(param1.data != false)
         {
            MainData.getInstance().spiritGroupData.updateProtoData(param1.data);
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = int(param1.callbackParames[3]);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("spirit.64"),_loc3_),
               "textFormat":TextFormatLib.format_verdana_0x00FF00_14px
            });
            sendNotification(NoticeConst.SC_SPIRIT_INFO_GOLDADDEXP,_loc2_.toString());
         }
      }
      
      public function goldOneKeyAddExp(param1:int, param2:int, param3:int, param4:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SPIRIT_INFO_GOLDADDEXP,this.goldOneKeyAddExpHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SPIRIT_INFO_GOLDADDEXP,new SocketCallback(NetConst.RE_SPIRIT_INFO_GOLDADDEXP,[param1,param2,param3,param4]),param1,param2,param3,param4);
      }
      
      private function goldOneKeyAddExpHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SPIRIT_INFO_GOLDADDEXP,this.goldOneKeyAddExpHandler);
         if(param1.data != false)
         {
            MainData.getInstance().spiritGroupData.updateProtoData(param1.data);
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = int(param1.callbackParames[2]);
            _loc4_ = int(param1.callbackParames[3]);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("spirit.65"),_loc3_,_loc4_),
               "textFormat":TextFormatLib.format_verdana_0x00FF00_14px
            });
            sendNotification(NoticeConst.SC_SPIRIT_INFO_GOLDADDEXP,_loc2_.toString());
         }
      }
      
      public function useItemToAddExp(param1:int, param2:int, param3:int, param4:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SPIRIT_INFO_ITEMADDEXP,this.itemAddExpHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SPIRIT_INFO_ITEMADDEXP,new SocketCallback(NetConst.RE_SPIRIT_INFO_ITEMADDEXP,[param1,param2,param3,param4]),param1,param2,param3,param4);
      }
      
      private function itemAddExpHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:* = undefined;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:IBasicInterface = null;
         var _loc9_:String = null;
         var _loc10_:Item = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SPIRIT_INFO_ITEMADDEXP,this.itemAddExpHandler);
         if(param1.data != false)
         {
            _loc2_ = param1.data.bagInfo;
            for(_loc3_ in _loc2_)
            {
               _loc10_ = ItemFactory.creatItem(_loc2_[_loc3_]);
               MainData.getInstance().bagData.setGridItem(_loc3_,_loc10_);
            }
            MainData.getInstance().spiritGroupData.updateProtoData(param1.data.userElvesInfo);
            _loc4_ = int(param1.callbackParames[0]);
            _loc5_ = int(param1.callbackParames[1]);
            _loc6_ = int(param1.callbackParames[2]);
            _loc7_ = int(param1.callbackParames[3]);
            _loc8_ = ItemManager.getInstance().getItemTemplate(_loc5_.toString());
            _loc9_ = "<font color=\"" + MessageReceive.parseColor(ItemQualityInfo.getQualityColor(_loc8_.quality)) + "\">" + _loc8_.name + "</font>";
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("spirit.66"),_loc9_,_loc6_,_loc7_),
               "textFormat":TextFormatLib.format_verdana_0x00FF00_14px
            });
            sendNotification(NoticeConst.SC_SPIRIT_INFO_ITEMADDEXP,_loc4_.toString());
         }
      }
      
      public function putElvesToCave(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SPIRIT_SCENE_PUTINTOCAVE,this.putIntoCaveHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SPIRIT_SCENE_PUTINTOCAVE,new SocketCallback(NetConst.RE_SPIRIT_SCENE_PUTINTOCAVE,[param1]),param1);
      }
      
      private function putIntoCaveHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:SpiritData = null;
         var _loc4_:HeroDetailData = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SPIRIT_SCENE_PUTINTOCAVE,this.putIntoCaveHandler);
         if(param1.data != false)
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = MainData.getInstance().spiritGroupData.getSpiritDataByUid(_loc2_.toString());
            if(_loc3_.owner)
            {
               _loc4_ = MainData.getInstance().groupData.indexHeroByid(_loc3_.owner);
               _loc4_.elveInfo.elveid = 0;
               sendNotification(NoticeConst.SC_EQUIPPET_CHANGEFIGHT);
            }
            MainData.getInstance().spiritGroupData.updateProtoData(param1.data);
            sendNotification(NoticeConst.SC_SPIRIT_SCENE_PUTINTOCAVE,_loc2_.toString());
         }
      }
      
      public function openForestSlot() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SPIRIT_SCENE_OPENFORESTSLOT,this.openForestSlotHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SPIRIT_SCENE_OPENFORESTSLOT,new SocketCallback(NetConst.RE_SPIRIT_SCENE_OPENFORESTSLOT));
      }
      
      private function openForestSlotHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SPIRIT_SCENE_OPENFORESTSLOT,this.openForestSlotHandler);
         if(param1.error == "ok")
         {
            MainData.getInstance().spiritGroupData.updateProtoData(param1.data);
            sendNotification(NoticeConst.SC_SPIRIT_SCENE_OPENFORESTSLOT);
         }
      }
      
      public function getHuntReward() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SPIRIT_SCENE_GETHUNTREWARD,this.getHuntRewardHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SPIRIT_SCENE_GETHUNTREWARD,new SocketCallback(NetConst.RE_SPIRIT_SCENE_GETHUNTREWARD));
      }
      
      private function getHuntRewardHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:Dictionary = null;
         var _loc4_:* = undefined;
         var _loc5_:String = null;
         var _loc6_:Number = NaN;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:Item = null;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:IBasicInterface = null;
         var _loc13_:String = null;
         var _loc14_:String = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SPIRIT_SCENE_GETHUNTREWARD,this.getHuntRewardHandler);
         if(param1.data != false)
         {
            _loc2_ = param1.data.baginfo;
            _loc3_ = new Dictionary();
            for(_loc4_ in _loc2_)
            {
               _loc7_ = int(_loc2_[_loc4_].item_template_id);
               if(_loc7_)
               {
                  _loc8_ = int(MainData.getInstance().bagData.getNumItemByItemTemplate(_loc7_));
                  _loc9_ = ItemFactory.creatItem(_loc2_[_loc4_]);
                  MainData.getInstance().bagData.setGridItem(_loc4_,_loc9_);
                  _loc10_ = int(MainData.getInstance().bagData.getNumItemByItemTemplate(_loc7_));
                  _loc11_ = _loc10_ - _loc8_;
                  _loc3_[_loc7_] = _loc3_[_loc7_] ? _loc3_[_loc7_] + _loc11_ : _loc11_;
               }
               else
               {
                  _loc9_ = ItemFactory.creatItem(_loc2_[_loc4_]);
                  MainData.getInstance().bagData.setGridItem(_loc4_,_loc9_);
               }
            }
            for(_loc5_ in _loc3_)
            {
               _loc12_ = ItemManager.getInstance().getItemTemplate(_loc5_.toString());
               _loc13_ = "<font color=\"" + MessageReceive.parseColor(ItemQualityInfo.getQualityColor(_loc12_.quality)) + "\">" + _loc12_.name + "</font>";
               _loc14_ = StringUtil.substitute(Globalization.getString("spirit.67"),_loc13_,_loc3_[_loc5_]);
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":_loc14_,
                  "textFormat":TextFormatLib.format_verdana_0x00FF00_14px
               });
            }
            _loc6_ = TimeManager.getInstance().getTime() / 1000;
            MainData.getInstance().spiritGroupData.updateProtoData(param1.data.userElvesInfo);
            sendNotification(NoticeConst.SC_SPIRIT_SCENE_GETHUNTREWARD);
         }
      }
      
      public function getSpiritInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SPIRITINFO_GET,this.getSpiritInfoHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SPIRITINFO_GET,new SocketCallback(NetConst.RE_SPIRITINFO_GET));
      }
      
      private function getSpiritInfoHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SPIRITINFO_GET,this.getSpiritInfoHandler);
         if(param1.data != false)
         {
            MainData.getInstance().spiritGroupData.updateProtoData(param1.data);
            sendNotification(NoticeConst.SC_SPIRIT_GETGROUPINFO);
         }
      }
      
      public function heritageExp(param1:int, param2:int, param3:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SPIRIT_HERITAGE_EXP,this.heritageExpHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SPIRIT_HERITAGE_EXP,new SocketCallback(NetConst.RE_SPIRIT_HERITAGE_EXP,[param1,param2,param3]),param1,param2,param3);
      }
      
      private function heritageExpHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:Object = null;
         var _loc4_:* = undefined;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:Item = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SPIRIT_HERITAGE_EXP,this.heritageExpHandler);
         if(param1.data != false)
         {
            _loc2_ = param1.data.bagInfo;
            _loc3_ = SpiritManager.instance.getBagInfoChangeNum(_loc2_);
            for(_loc4_ in _loc2_)
            {
               _loc7_ = ItemFactory.creatItem(_loc2_[_loc4_]);
               MainData.getInstance().bagData.setGridItem(_loc4_,_loc7_);
            }
            MainData.getInstance().spiritGroupData.updateProtoData(param1.data.userElvesInfo);
            _loc5_ = int(param1.callbackParames[0]);
            _loc6_ = int(param1.callbackParames[1]);
            sendNotification(NoticeConst.SC_SPIRIT_HERITAGE_EXP,{
               "src":_loc5_,
               "des":_loc6_
            });
         }
      }
   }
}

