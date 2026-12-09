package petRoomModule.proxy
{
   import game.data.MainData;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class PetRoomProxy extends Proxy
   {
      
      public static const NAME:String = "PetRoomProxy";
      
      public function PetRoomProxy(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
      }
      
      public function getPetRoomInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GET_PETROOM_INFO,this.petRoomInfoHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_PETROOM_INFO,new SocketCallback(NetConst.RE_GET_PETROOM_INFO));
      }
      
      private function petRoomInfoHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GET_PETROOM_INFO,this.petRoomInfoHandler);
         if(param1.error == "ok")
         {
            _loc2_ = new Object();
            _loc2_ = param1.data;
            sendNotification(NoticeConst.SC_GET_PETROOM_INFO,_loc2_);
         }
      }
      
      public function getCopetRoomInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_COPET_GETUSERPETCOLLECTIONINFO,this.copetInfoHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_COPET_GETUSERPETCOLLECTIONINFO,new SocketCallback(NetConst.RE_COPET_GETUSERPETCOLLECTIONINFO));
      }
      
      public function copetInfoHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_COPET_GETUSERPETCOLLECTIONINFO,this.copetInfoHandler);
         if(param1.error == "ok")
         {
            _loc2_ = new Object();
            _loc2_ = param1.data;
            sendNotification(NoticeConst.SC_GET_COPETROOM_INFO,_loc2_);
         }
      }
      
      public function getPetRoomAward(param1:int, param2:String, param3:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GET_PETROOM_AWARD,this.petRoomAwardHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_PETROOM_AWARD,new SocketCallback(NetConst.RE_GET_PETROOM_AWARD,[param1,param2,param3]),param1);
      }
      
      private function petRoomAwardHandler(param1:SocketDataEvent) : void
      {
         var _loc6_:Object = null;
         var _loc7_:* = undefined;
         var _loc8_:Object = null;
         var _loc9_:int = 0;
         var _loc10_:Item = null;
         var _loc11_:int = 0;
         var _loc2_:int = int((param1.callbackParames as Array)[0]);
         var _loc3_:String = (param1.callbackParames as Array)[1];
         var _loc4_:int = int((param1.callbackParames as Array)[2]);
         var _loc5_:String = "";
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GET_PETROOM_AWARD,this.petRoomAwardHandler);
         if(param1.data != "err")
         {
            param1.data.bag.belly && (MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + int(param1.data.bag.belly));
            _loc5_ = _loc5_ + ("\n" + Globalization.beili + " +" + param1.data.bag.belly);
            param1.data.bag.belly && (_loc5_);
            param1.data.bag.experience && (MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num + int(param1.data.bag.experience));
            _loc5_ = _loc5_ + ("\n" + Globalization.yueli + " +" + param1.data.bag.experience);
            param1.data.bag.experience && (_loc5_);
            param1.data.bag.gold && (MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num + int(param1.data.bag.gold));
            _loc5_ = _loc5_ + ("\n" + Globalization.jinbi + " +" + param1.data.bag.gold);
            param1.data.bag.gold && (_loc5_);
            param1.data.bag.execution && (MainData.getInstance().userData.cur_execution = MainData.getInstance().userData.cur_execution + int(param1.data.bag.execution));
            _loc5_ = _loc5_ + ("\n" + Globalization.xingdongli + " +" + param1.data.bag.execution);
            param1.data.bag.execution && (_loc5_);
            param1.data.bag.prestige && (MainData.getInstance().userData.prestige_num = MainData.getInstance().userData.prestige_num + int(param1.data.bag.prestige));
            _loc5_ = _loc5_ + ("\n" + Globalization.shengwang + " +" + param1.data.bag.prestige);
            param1.data.bag.prestige && (_loc5_);
            _loc5_ = _loc5_ + ("\n" + Globalization.getString("abysscopy.24") + "+" + param1.data.bag.jew_element);
            param1.data.bag.jew_element && (_loc5_);
            _loc5_ = _loc5_ + ("\n" + Globalization.getString("abysscopy.25") + "+" + param1.data.bag.jew_energy);
            param1.data.bag.jew_energy && (_loc5_);
            _loc6_ = param1.data.bag.grid;
            for(_loc7_ in _loc6_)
            {
               _loc9_ = int(MainData.getInstance().bagData.getNumItemByItemTemplate(_loc6_[_loc7_].item_template_id));
               _loc10_ = ItemFactory.creatItem(_loc6_[_loc7_]);
               _loc11_ = _loc10_.item_num - _loc9_;
               _loc5_ += "\n" + _loc10_.name + "+" + _loc11_;
               MainData.getInstance().bagData.setGridItem(_loc7_,_loc10_);
            }
            _loc8_ = param1.data.ids;
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("petRoom.16") + _loc5_,
               "textFormat":TextFormatLib.format_verdana_0x00FF00_14px
            });
            sendNotification(NoticeConst.SC_GET_PETROOM_AWARD,{
               "type":_loc2_,
               "prizedOb":_loc8_,
               "typeName":_loc3_,
               "hasPetNum":_loc4_
            });
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("petRoom.17"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
      }
      
      public function changePet(param1:Object) : void
      {
         if(int(param1[0]) > 30000)
         {
            BabelTimeSocket.getInstance().regCallback(NetConst.RE_COPET_SETSHOWCOPETID,this.changePetHandler);
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_COPET_SETSHOWCOPETID,new SocketCallback(NetConst.RE_COPET_SETSHOWCOPETID,[param1]),int(param1[1]));
         }
         else
         {
            BabelTimeSocket.getInstance().regCallback(NetConst.RE_PET_SETSHOWPETID,this.changePetHandler);
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PET_SETSHOWPETID,new SocketCallback(NetConst.RE_PET_SETSHOWPETID,[param1]),int(param1[1]));
         }
      }
      
      private function changePetHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = int(param1.callbackParames[0][0]);
         var _loc3_:int = int(param1.callbackParames[0][1]);
         if(_loc2_ > 30000)
         {
            BabelTimeSocket.getInstance().removeCallback(NetConst.RE_COPET_SETSHOWCOPETID,this.changePetHandler);
         }
         else
         {
            BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PET_SETSHOWPETID,this.changePetHandler);
         }
         if(param1.error == "ok")
         {
            if(_loc2_ > 30000)
            {
               MainData.getInstance().petDeputyData.cur_show_copet = _loc3_;
            }
            else
            {
               MainData.getInstance().petGroupData.cur_show_pet = _loc3_;
            }
            sendNotification(NoticeConst.SC_PET_SETSHOWPETID);
         }
      }
      
      public function getCopetRoomAward(param1:int, param2:String, param3:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_COPET_PETROOM_AWARD,this.copetRoomAwardHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_COPET_GETPRIZE,new SocketCallback(NetConst.RE_COPET_PETROOM_AWARD,[param1,param2,param3]),param1);
      }
      
      public function copetRoomAwardHandler(param1:SocketDataEvent) : void
      {
         var _loc6_:Object = null;
         var _loc7_:* = undefined;
         var _loc8_:Object = null;
         var _loc9_:int = 0;
         var _loc10_:Item = null;
         var _loc11_:int = 0;
         var _loc2_:int = int((param1.callbackParames as Array)[0]);
         var _loc3_:String = (param1.callbackParames as Array)[1];
         var _loc4_:int = int((param1.callbackParames as Array)[2]);
         var _loc5_:String = "";
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_COPET_PETROOM_AWARD,this.copetRoomAwardHandler);
         if(param1.data != "err")
         {
            param1.data.bag.belly && (MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + int(param1.data.bag.belly));
            _loc5_ = _loc5_ + ("\n" + Globalization.beili + " +" + param1.data.bag.belly);
            param1.data.bag.belly && (_loc5_);
            param1.data.bag.experience && (MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num + int(param1.data.bag.experience));
            _loc5_ = _loc5_ + ("\n" + Globalization.yueli + " +" + param1.data.bag.experience);
            param1.data.bag.experience && (_loc5_);
            param1.data.bag.gold && (MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num + int(param1.data.bag.gold));
            _loc5_ = _loc5_ + ("\n" + Globalization.jinbi + " +" + param1.data.bag.gold);
            param1.data.bag.gold && (_loc5_);
            param1.data.bag.execution && (MainData.getInstance().userData.cur_execution = MainData.getInstance().userData.cur_execution + int(param1.data.bag.execution));
            _loc5_ = _loc5_ + ("\n" + Globalization.xingdongli + " +" + param1.data.bag.execution);
            param1.data.bag.execution && (_loc5_);
            param1.data.bag.prestige && (MainData.getInstance().userData.prestige_num = MainData.getInstance().userData.prestige_num + int(param1.data.bag.prestige));
            _loc5_ = _loc5_ + ("\n" + Globalization.shengwang + " +" + param1.data.bag.prestige);
            param1.data.bag.prestige && (_loc5_);
            _loc5_ = _loc5_ + ("\n" + Globalization.getString("abysscopy.24") + "+" + param1.data.bag.jew_element);
            param1.data.bag.jew_element && (_loc5_);
            _loc5_ = _loc5_ + ("\n" + Globalization.getString("abysscopy.25") + "+" + param1.data.bag.jew_energy);
            param1.data.bag.jew_energy && (_loc5_);
            _loc6_ = param1.data.bag.grid;
            for(_loc7_ in _loc6_)
            {
               _loc9_ = int(MainData.getInstance().bagData.getNumItemByItemTemplate(_loc6_[_loc7_].item_template_id));
               _loc10_ = ItemFactory.creatItem(_loc6_[_loc7_]);
               _loc11_ = _loc10_.item_num - _loc9_;
               _loc5_ += "\n" + _loc10_.name + "+" + _loc11_;
               MainData.getInstance().bagData.setGridItem(_loc7_,_loc10_);
            }
            _loc8_ = param1.data.ids;
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("petRoom.16") + _loc5_,
               "textFormat":TextFormatLib.format_verdana_0x00FF00_14px
            });
            sendNotification(NoticeConst.SC_GET_COPETROOM_AWARD,{
               "type":_loc2_,
               "prizedOb":_loc8_,
               "typeName":_loc3_,
               "hasPetNum":_loc4_
            });
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("petRoom.17"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
      }
   }
}

