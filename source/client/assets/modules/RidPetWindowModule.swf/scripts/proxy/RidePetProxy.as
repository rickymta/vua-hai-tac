package proxy
{
   import flash.geom.Point;
   import game.data.MainData;
   import game.items.ItemManager;
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class RidePetProxy extends Proxy
   {
      
      public static const NAME:String = "RidePetProxy";
      
      public function RidePetProxy()
      {
         super(NAME);
      }
      
      public function getInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_RIDE_INFO,this.getRideInfo);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_RIDE_INFO,new SocketCallback(NetConst.RE_RIDE_INFO));
      }
      
      public function getRideInfo(param1:SocketDataEvent) : void
      {
         if(param1.error == "ok")
         {
            sendNotification(NoticeConst.SC_GET_RIDE_INFO,param1.data);
         }
      }
      
      public function ridePet(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_RIDE_PET_INFO,this.ridePetInfo);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_RIDE_PET_INFO,new SocketCallback(NetConst.RE_RIDE_PET_INFO,[param1]),param1);
      }
      
      public function ridePetInfo(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         if(param1.error == "ok")
         {
            _loc2_ = int(param1.callbackParames[0]);
            sendNotification(NoticeConst.SC_RIDE_PET,_loc2_);
         }
      }
      
      public function demousePet() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_DEMOUNT_PET_INFO,this.getDemoutInfo);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_DEMOUNT_PET_INFO,new SocketCallback(NetConst.RE_DEMOUNT_PET_INFO));
      }
      
      public function getDemoutInfo(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_DEMOUNT_PET_INFO,this.getDemoutInfo);
         if(param1.error == "ok")
         {
            sendNotification(NoticeConst.SC_DEMOUNT_PET);
         }
      }
      
      public function hidePet(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_RIDE_SETSHOWSTATUS,this.hidePetInfo);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_RIDE_SETSHOWSTATUS,new SocketCallback(NetConst.RE_RIDE_SETSHOWSTATUS,[param1]),param1);
      }
      
      public function hidePetInfo(param1:SocketDataEvent) : void
      {
         var _loc2_:Boolean = false;
         if(param1.error == "ok")
         {
            _loc2_ = Boolean(param1.callbackParames[0]);
            sendNotification(NoticeConst.SC_HIDE_RIDE_PET,_loc2_);
         }
      }
      
      public function horsemanship() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_RIDING_GETINFO,this.horsemanshipReturn);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_RIDING_GETINFO,new SocketCallback(NetConst.RE_RIDING_GETINFO));
      }
      
      public function horsemanshipReturn(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_RIDING_GETINFO,this.horsemanshipReturn);
         if(param1.error == "ok")
         {
            sendNotification(NoticeConst.SC_GETHORSEMANSHIP_INFO,[param1.data,0]);
         }
      }
      
      public function trainRiding(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_RIDING_TRAIN,this.trainRidingRetrun);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_RIDING_TRAIN,new SocketCallback(NetConst.RE_RIDING_TRAIN,[param1[0],param1[1]]),int(param1[0]));
      }
      
      public function trainRidingRetrun(param1:SocketDataEvent) : void
      {
         var id:int = 0;
         var level:int = 0;
         var xml:XML = null;
         var arr:Array = null;
         var itemArr:Array = null;
         var key:String = null;
         var item:IBasicInterface = null;
         var itemNum:int = 0;
         var item1:IBasicInterface = null;
         var item_num1:int = 0;
         var e:SocketDataEvent = param1;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_RIDING_TRAIN,this.trainRidingRetrun);
         if(e.error == "ok")
         {
            id = int(e.callbackParames[0]);
            level = int(e.callbackParames[1]);
            xml = XmlManager.getXml("mounts_riding").elements().(@level == level)[0];
            switch(id)
            {
               case 1:
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":StringUtil.substitute(Globalization.getString("ridePet.14"),xml.@free_exp),
                     "textFormat":TextFormatLib.format_0x00FF00_14px
                  });
                  break;
               case 2:
                  if(e.data.hasOwnProperty("baginfo"))
                  {
                     for(key in e.data.baginfo)
                     {
                        MainData.getInstance().bagData.setGridItem(int(key),ItemFactory.creatItem(e.data.baginfo[key]));
                     }
                  }
                  arr = String(xml.@item_num).split(",");
                  itemArr = String(arr[0]).split("|");
                  if(itemArr[0])
                  {
                     item = ItemManager.getInstance().getItemTemplate(itemArr[0]);
                     itemNum = int(MainData.getInstance().bagData.getNumItemByItemTemplate(itemArr[0]));
                  }
                  if(itemArr[1])
                  {
                     item1 = ItemManager.getInstance().getItemTemplate(itemArr[1]);
                     item_num1 = int(MainData.getInstance().bagData.getNumItemByItemTemplate(itemArr[1]));
                  }
                  if(arr[1] > itemNum)
                  {
                     if(itemNum == 0)
                     {
                        AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                           "text":StringUtil.substitute(Globalization.getString("ridePet.15"),arr[1],item1.name,xml.@item_exp),
                           "textFormat":TextFormatLib.format_0x00FF00_14px
                        });
                     }
                     else
                     {
                        AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                           "text":StringUtil.substitute(Globalization.getString("ridePet.16"),itemNum,item.name,arr[1] - itemNum,item1.name,xml.@item_exp),
                           "textFormat":TextFormatLib.format_0x00FF00_14px
                        });
                     }
                  }
                  else
                  {
                     AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":StringUtil.substitute(Globalization.getString("ridePet.17"),arr[1],item.name,xml.@item_exp),
                        "textFormat":TextFormatLib.format_0x00FF00_14px
                     });
                  }
                  break;
               case 3:
                  MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - int(xml.@coin_num);
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":StringUtil.substitute(Globalization.getString("ridePet.18"),xml.@coin_num,xml.@coin_exp),
                     "textFormat":TextFormatLib.format_0x00FF00_14px
                  });
                  break;
               case 4:
                  MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - int(xml.@vipcoin_num);
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":StringUtil.substitute(Globalization.getString("ridePet.18"),xml.@vipcoin_num,xml.@vipcoin_exp),
                     "textFormat":TextFormatLib.format_0x00FF00_14px
                  });
            }
            sendNotification(NoticeConst.SC_GETHORSEMANSHIP_INFO,[e.data,1]);
         }
      }
      
      public function getRidingInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_COLLECTRIDE_GETINFO,this.getRidingInfoHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_COLLECTRIDE_GETINFO,new SocketCallback(NetConst.RE_COLLECTRIDE_GETINFO));
      }
      
      private function getRidingInfoHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_COLLECTRIDE_GETINFO,this.getRidingInfoHandler);
         if(param1.error == "ok")
         {
            if(param1.data)
            {
               sendNotification(NoticeConst.SC_GETCOLLECTRIDE_GETINFO,param1.data.rewardInfo);
            }
         }
      }
      
      public function getRidingPrizeInfo(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_COLLECTRIDE_SENDREWARD,this.getRidingPrizeInfoHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_COLLECTRIDE_SENDREWARD,new SocketCallback(NetConst.RE_COLLECTRIDE_SENDREWARD,[param1]),param1);
      }
      
      private function getRidingPrizeInfoHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:String = null;
         var _loc4_:Array = null;
         var _loc5_:* = undefined;
         var _loc6_:int = 0;
         var _loc7_:Item = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_COLLECTRIDE_SENDREWARD,this.getRidingPrizeInfoHandler);
         if(param1.error == "ok")
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = Globalization.getString("changeRoleWord.1");
            _loc4_ = [];
            for(_loc5_ in param1.data)
            {
               _loc6_ = int(MainData.getInstance().bagData.userBag.numItem(param1.data[_loc5_].item_id));
               _loc7_ = ItemFactory.creatItem(param1.data[_loc5_]);
               _loc4_.push({
                  "tempId":_loc7_.itemTemplateID,
                  "point":new Point(700,450)
               });
               MainData.getInstance().bagData.setGridItem(int(_loc5_),_loc7_);
               _loc3_ += "\n" + MainData.getInstance().bagData.userBag.getGridByIndex(_loc5_).name + "*" + String(param1.data[_loc5_].item_num - _loc6_);
            }
            sendNotification(NoticeConst.SC_GETROLEPRIZE,_loc2_);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc3_,
               "textFormat":TextFormatLib.format_0x00FF00_14px,
               "runTime":4
            });
            if(_loc4_.length)
            {
               sendNotification(NoticeConst.ITEM_EFFECT_CHIP,{"itemInfo":_loc4_});
            }
         }
      }
   }
}

