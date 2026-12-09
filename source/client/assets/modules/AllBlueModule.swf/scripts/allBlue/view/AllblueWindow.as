package allBlue.view
{
   import allBlue.mediator.AllblueMediator;
   import allBlue.view.fish.FriendListWin;
   import allBlue.view.mainUI.FriendFishMainUI;
   import allBlue.view.mainUI.MyFishMainUI;
   import flash.events.MouseEvent;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModulePart;
   import mmo.Config;
   import mmo.Core;
   
   public class AllblueWindow extends ModulePart
   {
      
      public static var breedTimesMax:int;
      
      private var _materialWin:MaterialCollectWin;
      
      public var myFishUI:MyFishMainUI;
      
      public var friendFishUI:FriendFishMainUI;
      
      public var friendListWin:FriendListWin;
      
      public function AllblueWindow()
      {
         var topId:int = 0;
         var topXML:XML = null;
         var topXMLList:XMLList = null;
         super();
         this.isLive = false;
         topId = int(Config.TOPLIMIT_ALLBLUE_BREED);
         topXML = XmlManager.getXml("top_limit");
         topXMLList = topXML.children().(@id == topId);
         breedTimesMax = int(topXMLList.@topLimit);
         this.myFishUI = new MyFishMainUI();
         this.addChild(this.myFishUI);
         this.friendFishUI = new FriendFishMainUI();
         this.friendFishUI.exitBtn.addEventListener(MouseEvent.CLICK,this.onExitFriend);
         this.friendListWin = new FriendListWin();
         this.friendListWin.x = Core.stgW - 16;
         this.friendListWin.y = Core.stgH - 472 >> 1;
         this.addChild(this.friendListWin);
         AppFacade.instance.registerMediator(new AllblueMediator(this));
      }
      
      private function onExitFriend(param1:MouseEvent) : void
      {
         this.updateAllBlueUI(true);
      }
      
      public function showMaterialWin(param1:Boolean, param2:Boolean) : void
      {
         this._materialWin = new MaterialCollectWin();
         this.addChildAt(this._materialWin,0);
         if(param1)
         {
            this._materialWin.showBtn(1);
         }
         if(param2)
         {
            this._materialWin.showBtn(2);
         }
      }
      
      public function showFishBg(param1:Boolean) : void
      {
         this.myFishUI.addFishUI(param1);
      }
      
      public function updateAllBlueUI(param1:Boolean) : void
      {
         if(param1)
         {
            this.friendFishUI.parent && this.friendFishUI.parent.removeChild(this.friendFishUI);
            this.friendFishUI.removeFriendFish();
            this.myFishUI.closeFishCatch();
            this.addChildAt(this.myFishUI,0);
            this._materialWin && this.addChildAt(this._materialWin,0);
            AppFacade.instance.sendNotification(NoticeConst.CS_GET_FISH_ORDER_INFO);
         }
         else
         {
            this.myFishUI.parent && this.myFishUI.parent.removeChild(this.myFishUI);
            this._materialWin && this._materialWin.parent && this._materialWin.parent.removeChild(this._materialWin);
            this.addChild(this.friendFishUI);
            this.addChild(this.friendListWin);
         }
      }
      
      public function showAllblueLevelUpWin() : void
      {
         this._materialWin.showAllblueLevelUpWin();
      }
      
      public function stageResize() : void
      {
         this.myFishUI.resize();
         this.friendFishUI.resize();
         this.friendListWin.resize();
         if(this._materialWin)
         {
            this._materialWin.stageResize();
         }
      }
      
      override public function dispose() : void
      {
         this.myFishUI.fishOrderUI.stopAllTimer();
         this.friendFishUI.stopAllTimer();
         AppFacade.instance.removeMediator(AllblueMediator.NAME);
         super.dispose();
      }
   }
}

