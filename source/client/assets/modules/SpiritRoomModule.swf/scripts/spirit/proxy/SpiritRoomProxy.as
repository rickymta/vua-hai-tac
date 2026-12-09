package spirit.proxy
{
   import flash.utils.Dictionary;
   import game.data.MainData;
   import game.data.spirit.SpiritData;
   import game.items.ItemQualityInfo;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.manager.XmlManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import game.xmlParsers.user.VIPData;
   import game.xmlParsers.user.VIPManager;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class SpiritRoomProxy extends Proxy
   {
      
      public static const NAME:String = "SpiritRoomProxy";
      
      public function SpiritRoomProxy()
      {
         super(NAME);
      }
      
      public function getPetLv(param1:int) : int
      {
         return MainData.getInstance().petGroupData.getPetDataByPetID(String(param1)).lv;
      }
      
      public function getUserHeroLv() : int
      {
         return MainData.getInstance().groupData.roleModle.level;
      }
      
      public function getCanGoldRapid() : Boolean
      {
         var _loc1_:VIPData = VIPManager.instance.getVIPDataByVIP(this.getUserVIP());
         return _loc1_.petCanGoldRapid();
      }
      
      public function getUserVIP() : int
      {
         return MainData.getInstance().userData.vip;
      }
      
      public function getCurSlots() : int
      {
         return MainData.getInstance().spiritGroupData.forest_slots;
      }
      
      public function getCurDepotSlots() : int
      {
         return MainData.getInstance().spiritGroupData.cave_slots;
      }
      
      public function getMaxSlots() : int
      {
         var _loc1_:Array = VIPManager.instance.getVIPDataByVIP(MainData.getInstance().userData.vip).openSlotneed;
         return _loc1_.length;
      }
      
      public function getMaxDepotSlots() : int
      {
         var _loc1_:String = XmlManager.geniusStoreXml.children().attribute("cave_open_need_gold");
         var _loc2_:Array = _loc1_.split("|");
         return _loc2_.length;
      }
      
      public function getOpenDepotSlotNeedGold() : int
      {
         var _loc1_:int = int(MainData.getInstance().spiritGroupData.cave_slots);
         var _loc2_:String = XmlManager.geniusStoreXml.children().attribute("cave_open_need_gold");
         var _loc3_:Array = _loc2_.split("|");
         if(_loc1_ > _loc3_.length - 1)
         {
            _loc1_ = _loc3_.length - 1;
         }
         return int(_loc3_[_loc1_]);
      }
      
      public function getTakePetList() : Array
      {
         return MainData.getInstance().spiritGroupData.spiritList.filter(this.filterPetFun);
      }
      
      private function filterPetFun(param1:SpiritData, param2:int, param3:Array) : Boolean
      {
         return !param1.cave_status;
      }
      
      public function getAllPetList() : Array
      {
         return MainData.getInstance().spiritGroupData.spiritList;
      }
      
      public function getDepotPetList() : Array
      {
         return MainData.getInstance().spiritGroupData.spiritList.filter(this.filterDepotFun);
      }
      
      private function filterDepotFun(param1:SpiritData, param2:int, param3:Array) : Boolean
      {
         return param1.cave_status;
      }
      
      public function getPetDic() : Dictionary
      {
         var _loc1_:Dictionary = new Dictionary();
         var _loc2_:Array = this.getTakePetList();
         var _loc3_:int = int(_loc2_.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc1_[SpiritData(_loc2_[_loc4_]).id] = _loc2_[_loc4_];
            _loc4_++;
         }
         return _loc1_;
      }
      
      public function createPet() : Object
      {
         return {};
      }
      
      public function getItemNumByTempID(param1:int) : int
      {
         return MainData.getInstance().bagData.userBag.numItems(param1);
      }
      
      public function openNewSlot() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_OPEN_SPIRITCAVE_SLOT,this.reOpenNewSlot);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_OPEN_SPIRITCAVE_SLOT,new SocketCallback(NetConst.RE_OPEN_SPIRITCAVE_SLOT));
      }
      
      private function reOpenNewSlot(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_OPEN_SPIRITCAVE_SLOT,this.reOpenNewSlot);
         var _loc2_:Object = param1.data;
         var _loc3_:int = this.getOpenDepotSlotNeedGold();
         if(param1.data)
         {
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc3_;
            MainData.getInstance().spiritGroupData.cave_slots = int(param1.data.cave_slots);
            sendNotification(NoticeConst.SC_OPENSPIRIT_CAVES_HOLES,_loc2_);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("spiritRoom.11"),
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
         }
      }
      
      public function letSpiritFree(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TELL_SPIRITFREE,this.reLetSpiritFree);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TELL_SPIRITFREE,new SocketCallback(NetConst.RE_TELL_SPIRITFREE,[param1]),param1);
      }
      
      private function reLetSpiritFree(param1:SocketDataEvent) : void
      {
         var _loc4_:Object = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:String = null;
         var _loc9_:* = undefined;
         var _loc10_:String = null;
         var _loc11_:Item = null;
         var _loc12_:String = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TELL_SPIRITFREE,this.reLetSpiritFree);
         var _loc2_:Object = param1.data;
         var _loc3_:int = int((param1.callbackParames as Array)[0]);
         if(param1.data)
         {
            _loc4_ = param1.data.baginfo;
            _loc5_ = 0;
            _loc6_ = 0;
            _loc7_ = 0;
            _loc8_ = "";
            for(_loc9_ in _loc4_)
            {
               if(_loc4_[_loc9_].item_template_id)
               {
                  _loc5_ = int(MainData.getInstance().bagData.getNumItemByItemTemplate(_loc4_[_loc9_].item_template_id));
                  _loc11_ = ItemFactory.creatItem(_loc4_[_loc9_]);
                  MainData.getInstance().bagData.setGridItem(_loc9_,_loc11_);
                  _loc6_ = int(MainData.getInstance().bagData.getNumItemByItemTemplate(_loc4_[_loc9_].item_template_id));
                  _loc7_ = int(_loc6_ - _loc5_);
                  _loc12_ = MessageReceive.parseColor(ItemQualityInfo.getQualityColor(_loc11_.quality));
               }
               _loc8_ += StringUtil.substitute(Globalization.getString("spirit.6"),_loc12_,_loc11_.name,_loc7_);
            }
            _loc10_ = StringUtil.substitute(Globalization.getString("spirit.7"),_loc8_);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc10_,
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
            sendNotification(NoticeConst.SC_SPIRIT_FREE,_loc3_);
         }
      }
      
      public function spiritToforest(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PUT_SPIRIT_TOFOREST,this.reSpiritToforest);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PUT_SPIRIT_TOFOREST,new SocketCallback(NetConst.RE_PUT_SPIRIT_TOFOREST,[param1]),param1);
      }
      
      private function reSpiritToforest(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PUT_SPIRIT_TOFOREST,this.reSpiritToforest);
         var _loc2_:int = int((param1.callbackParames as Array)[0]);
         var _loc3_:Object = param1.data;
         if(param1.data)
         {
            MainData.getInstance().spiritGroupData.spiritList = [];
            MainData.getInstance().spiritGroupData.va_elvesinfo = param1.data.va_elvesinfo;
            MainData.getInstance().spiritGroupData.forest_slots = param1.data.forest_slots;
            sendNotification(NoticeConst.SC_SPIRITE_TOINFOREST,{
               "uid":_loc2_,
               "curData":_loc3_
            });
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("spiritRoom.12"),
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
         }
      }
      
      public function getSpiritBookInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GET_SPIRITBOOKINFO,this.reGetSpiritBookInfo);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_SPIRITBOOKINFO,new SocketCallback(NetConst.RE_GET_SPIRITBOOKINFO));
      }
      
      private function reGetSpiritBookInfo(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GET_SPIRITBOOKINFO,this.reGetSpiritBookInfo);
         var _loc2_:Object = param1.data;
         if(param1.data)
         {
            sendNotification(NoticeConst.SC_GETSPIRIT_BOOKINFO,_loc2_);
         }
      }
      
      public function getSpiritInfoFirst() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SPIRITINFO_GET,this.reGetSpiritInfoFirst);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SPIRITINFO_GET,new SocketCallback(NetConst.RE_SPIRITINFO_GET));
      }
      
      private function reGetSpiritInfoFirst(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SPIRITINFO_GET,this.reGetSpiritInfoFirst);
         var _loc2_:Object = param1.data;
         if(param1.data)
         {
            MainData.getInstance().spiritGroupData.spiritList = [];
            MainData.getInstance().spiritGroupData.va_elvesinfo = param1.data.va_elvesinfo;
            sendNotification(NoticeConst.SC_REFRESH_INFO_SPIRIT,_loc2_);
         }
      }
   }
}

