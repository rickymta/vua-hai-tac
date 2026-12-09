package mediator
{
   import command.RidePetCommand;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.interfaces.INotification;
   import proxy.RidePetProxy;
   import util.Globalization;
   import view.RidPetWindow;
   
   public class RidPetWindowMediator extends PirateMediator
   {
      
      public static const NAME:String = "RidPetWindowMediator";
      
      public function RidPetWindowMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.getView().showHander = this.show;
      }
      
      public function show(param1:Object) : void
      {
         this.getView().showData(param1);
      }
      
      private function commonBtnHandler(param1:MouseEvent) : void
      {
         var xml:XML = null;
         var arr:Array = null;
         var itemArr:Array = null;
         var num:int = 0;
         var i:int = 0;
         var event:MouseEvent = param1;
         if(this.getView().isFullLevel)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("ridePet.10"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         xml = XmlManager.getXml("mounts_riding").elements().(@level == this.getView().level)[0];
         switch(event.currentTarget.name)
         {
            case "commonBtn":
               if(this.getView().freeTimes > 0)
               {
                  sendNotification(NoticeConst.CS_TRAIN_RIDING,[1,this.getView().level]);
                  break;
               }
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("ridePet.11"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            case "propBtn":
               arr = String(xml.@item_num).split(",");
               itemArr = String(arr[0]).split("|");
               num = 0;
               i = 0;
               while(i < itemArr.length)
               {
                  num += MainData.getInstance().bagData.getNumItemByItemTemplate(itemArr[i]);
                  i++;
               }
               if(num < int(arr[1]))
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("ridePet.12"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               sendNotification(NoticeConst.CS_TRAIN_RIDING,[2,this.getView().level]);
               break;
            case "goldBtn":
               if(MainData.getInstance().userData.gold_num < xml.@coin_num)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("ridePet.13"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               sendNotification(NoticeConst.CS_TRAIN_RIDING,[3,this.getView().level]);
               break;
            case "primeBtn":
               if(MainData.getInstance().userData.gold_num < xml.@vipcoin_num)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("ridePet.13"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               sendNotification(NoticeConst.CS_TRAIN_RIDING,[4,this.getView().level]);
         }
      }
      
      public function getView() : RidPetWindow
      {
         return this.viewComponent as RidPetWindow;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_GET_RIDE_INFO,NoticeConst.SC_RIDE_PET,NoticeConst.SC_DEMOUNT_PET,NoticeConst.SC_HIDE_RIDE_PET,NoticeConst.SC_GETHORSEMANSHIP_INFO,NoticeConst.SC_GETCOLLECTRIDE_GETINFO,NoticeConst.SC_GETROLEPRIZE];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = null;
         switch(param1.getName())
         {
            case NoticeConst.SC_GET_RIDE_INFO:
               _loc2_ = param1.getBody();
               this.getView().showData(_loc2_);
               break;
            case NoticeConst.SC_RIDE_PET:
               _loc2_ = param1.getBody();
               this.getView().setPet(_loc2_);
               break;
            case NoticeConst.SC_DEMOUNT_PET:
               this.getView().demountPet();
               break;
            case NoticeConst.SC_HIDE_RIDE_PET:
               _loc2_ = param1.getBody();
               this.getView().hidePet(Boolean(_loc2_));
               break;
            case NoticeConst.SC_GETHORSEMANSHIP_INFO:
               _loc2_ = param1.getBody();
               this.getView().setData(_loc2_[0],_loc2_[1]);
               break;
            case NoticeConst.SC_GETCOLLECTRIDE_GETINFO:
               this.getView().genosiderWin.setGenosiderData(param1.getBody());
               break;
            case NoticeConst.SC_GETROLEPRIZE:
               this.getView().genosiderWin.setDataUpdate(param1.getBody());
         }
      }
      
      override public function onRegister() : void
      {
         AppFacade.instance.registerProxy(new RidePetProxy());
         AppFacade.instance.registerCommand(NoticeConst.CS_GET_RIDE_INFO,RidePetCommand);
         AppFacade.instance.registerCommand(NoticeConst.CS_RIDE_PET,RidePetCommand);
         AppFacade.instance.registerCommand(NoticeConst.CS_DEMOUNT_PET,RidePetCommand);
         AppFacade.instance.registerCommand(NoticeConst.CS_HIDE_RIDE_PET,RidePetCommand);
         AppFacade.instance.registerCommand(NoticeConst.CS_GETHORSEMANSHIP_INFO,RidePetCommand);
         AppFacade.instance.registerCommand(NoticeConst.CS_TRAIN_RIDING,RidePetCommand);
         AppFacade.instance.registerCommand(NoticeConst.CS_GETCOLLECTRIDE_GETINFO,RidePetCommand);
         AppFacade.instance.registerCommand(NoticeConst.CS_GETROLEPRIZE,RidePetCommand);
      }
   }
}

