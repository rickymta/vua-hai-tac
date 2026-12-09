package astrolabe.mediator
{
   import astrolabe.proxy.AstrolabeProxy;
   import astrolabe.utill.AstrolabeUtill;
   import astrolabe.view.AstrolabeAttribute;
   import astrolabe.view.AstrolabeInfo;
   import astrolabe.view.utils.GL;
   import astrolabe.view.utils.TextureName;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.user.AstrolabeConst;
   import game.data.user.AstrolabeNode;
   import game.mvc.NoticeConst;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.event.TabEvent;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class AstrolabeAttributeMediator extends PirateMediator
   {
      
      public static const NAME:String = "astrolabe.mediator.AstrolabePropInfoMediator";
      
      private var _noteName:String;
      
      private var _noteBody:Object;
      
      public function AstrolabeAttributeMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
      }
      
      override public function onRegister() : void
      {
         if(this.comp.stage)
         {
            this._initStage();
         }
         else
         {
            this.comp.addEventListener(Event.ADDED_TO_STAGE,this._initStage);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_ASTROLABE_INIT,NoticeConst.ASTROLABE_OPEN_NEW_DOWER,NoticeConst.SC_ASTROLABE_MOUNT,NoticeConst.SC_ASTROLABE_DEMOUNT,NoticeConst.SC_ASTROLABE_UPGRADE_MAIN,NoticeConst.SC_ASTROLABE_UPGRADE_DOWER,NoticeConst.ASTROLABE_TRAY_ACTIVE,NoticeConst.ASTROLABE_SHOW,NoticeConst.SC_ASTROLABE_CHANAGE_TRAY];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = null;
         this._noteName = param1.getName();
         this._noteBody = param1.getBody();
         switch(this._noteName)
         {
            case NoticeConst.SC_ASTROLABE_INIT:
               this.comp.setMainPane(this.proxy.getMainAttr(MainData.getInstance().astrolabeData.mainAddAll));
               if(MainData.getInstance().astrolabeData.hadOpenDower())
               {
                  this.comp.setGiftPane();
                  _loc2_ = String(MainData.getInstance().astrolabeData.currentTrayId);
                  if(int(_loc2_))
                  {
                     this.comp.setGiftFacEquipNow(_loc2_,MainData.getInstance().astrolabeData.giftFac,MainData.getInstance().astrolabeData.giftNameInfo);
                  }
                  else
                  {
                     this.comp.setGiftFacEquipNow(_loc2_);
                  }
               }
               else
               {
                  this.comp.setGiftFacEquipNow("",null,null,String(AstrolabeUtill.noOpenAlert()));
               }
               break;
            case NoticeConst.SC_ASTROLABE_UPGRADE_MAIN:
               this.comp.updateContent(this.proxy.getMainAttr(MainData.getInstance().astrolabeData.mainAddAll));
               break;
            case NoticeConst.SC_ASTROLABE_UPGRADE_DOWER:
               _loc2_ = String((MainData.getInstance().astrolabeData.starts[this._noteBody.currentStartId] as AstrolabeNode).trayID);
               this.comp.updateContent(this.proxy.getGiftAttr(_loc2_),_loc2_);
               break;
            case NoticeConst.SC_ASTROLABE_CHANAGE_TRAY:
               _loc2_ = String(MainData.getInstance().astrolabeData.currentViewTrayId);
               if(_loc2_ == "1")
               {
                  if(this.comp.tabPane.selectedIndex == 1)
                  {
                     this.comp.tabPane.selectedIndex = 0;
                  }
               }
               else
               {
                  if(this.comp.tabPane.selectedIndex == 0)
                  {
                     this.comp.tabPane.selectedIndex = 1;
                  }
                  this.comp.setGiftPane(_loc2_,this.proxy.getGiftAttr(_loc2_),MainData.getInstance().astrolabeData.giftFac,MainData.getInstance().astrolabeData.giftNameInfo);
               }
               break;
            case NoticeConst.ASTROLABE_OPEN_NEW_DOWER:
               this.comp.setGiftPane();
               break;
            case NoticeConst.SC_ASTROLABE_MOUNT:
               _loc2_ = String(MainData.getInstance().astrolabeData.currentTrayId);
               this.comp.setGiftFacEquipNow(_loc2_,MainData.getInstance().astrolabeData.giftFac,MainData.getInstance().astrolabeData.giftNameInfo);
               break;
            case NoticeConst.SC_ASTROLABE_DEMOUNT:
               this.comp.setGiftFacEquipNow("0");
               break;
            case NoticeConst.ASTROLABE_SHOW:
               _loc2_ = String(MainData.getInstance().astrolabeData.currentTrayId);
               if(Boolean(this.comp.giftFacNows[1]) && Boolean(int(_loc2_)))
               {
                  this.comp.newGiftFac(this.comp.giftFacNows,1,this.comp.mainPane,_loc2_,MainData.getInstance().astrolabeData.giftFac,MainData.getInstance().astrolabeData.giftNameInfo);
               }
               _loc2_ = String(MainData.getInstance().astrolabeData.currentViewTrayId);
               if(Boolean(this.comp.giftFacNows[0]) && Boolean(int(_loc2_)) && int(_loc2_) != AstrolabeConst.MAIN_ID)
               {
                  this.comp.newGiftFac(this.comp.giftFacNows,0,this.comp.giftAttrFacBox,_loc2_,MainData.getInstance().astrolabeData.giftFac,MainData.getInstance().astrolabeData.giftNameInfo);
               }
         }
      }
      
      private function _compMouseEvent(param1:MouseEvent) : void
      {
         var _loc2_:Sprite = null;
         if(param1.target is Button)
         {
            _loc2_ = param1.target as Button;
            switch(param1.type)
            {
               case MouseEvent.CLICK:
                  switch(_loc2_.name)
                  {
                     case AstrolabeAttribute.BTN_MAIN_INFO:
                        PopUpCenter.addPopUp(NAME + AstrolabeAttribute.BTN_MAIN_INFO,new AstrolabeInfo(TextureName.INFO_TITLE_MAIN,Globalization.getString(GL.INFO_MAIN)),true,true);
                        break;
                     case AstrolabeAttribute.BTN_GIFT_INFO:
                        PopUpCenter.addPopUp(NAME + AstrolabeAttribute.BTN_GIFT_INFO,new AstrolabeInfo(TextureName.INFO_TITLE_GIFT,Globalization.getString(GL.INFO_GIFT)),true,true);
                  }
            }
         }
      }
      
      private function _tabChangeHandler(param1:Event) : void
      {
         var _loc2_:String = null;
         if((param1.currentTarget as TabPane).selectedIndex)
         {
            _loc2_ = String(MainData.getInstance().astrolabeData.currentViewTrayId);
            if(_loc2_ == "1")
            {
               _loc2_ = MainData.getInstance().astrolabeData.currentTrayId == 0 ? AstrolabeConst.FIRST_OPEN_DOWER.toString() : MainData.getInstance().astrolabeData.currentTrayId.toString();
               this.comp.setGiftPane(_loc2_);
               sendNotification(NoticeConst.CS_ASTROLABE_CHANAGE_TRAY,{
                  "id":int(_loc2_),
                  "isMain":false
               });
            }
            this.comp.setGiftPane(_loc2_,this.proxy.getGiftAttr(_loc2_),MainData.getInstance().astrolabeData.giftFac,MainData.getInstance().astrolabeData.giftNameInfo);
         }
         else
         {
            sendNotification(NoticeConst.CS_ASTROLABE_CHANAGE_TRAY,{
               "id":AstrolabeConst.MAIN_ID,
               "isMain":true
            });
         }
      }
      
      private function _initStage(param1:Event = null) : void
      {
         if(param1)
         {
            this.comp.removeEventListener(Event.ADDED_TO_STAGE,this._initStage);
         }
         this.comp.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
         this.comp.tabPane.addEventListener(TabEvent.Tab_IndexChange,this._tabChangeHandler);
      }
      
      public function get proxy() : AstrolabeProxy
      {
         return facade.retrieveProxy(AstrolabeProxy.NAME) as AstrolabeProxy;
      }
      
      public function get comp() : AstrolabeAttribute
      {
         return viewComponent as AstrolabeAttribute;
      }
   }
}

