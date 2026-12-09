package warena.MVC.view.component.topListUI
{
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import util.DisplayHelper;
   import warena.MVC.model.ArenaMainDataProxy;
   
   public class ArenaTopListWindow extends UISprite
   {
      
      public static const NAME:String = "ArenaTopListWindow";
      
      private var uiList:Vector.<ArenaTopListItemUI>;
      
      public var skin0:UISkin;
      
      public var skin1:UISkin;
      
      public var skin2:UISkin;
      
      public var skin3:UISkin;
      
      public var skin4:UISkin;
      
      public var skin5:UISkin;
      
      public var skin6:UISkin;
      
      public var skin7:UISkin;
      
      public var skin8:UISkin;
      
      public var skin9:UISkin;
      
      public var skin10:UISkin;
      
      public var skin11:UISkin;
      
      public var skin12:UISkin;
      
      public var mingciLabel:Label;
      
      public var xingMingLabel:Label;
      
      public var jinBiLabel:Label;
      
      public var exitBtn:Button;
      
      private const _width:uint = 245;
      
      private const _height:uint = 400;
      
      public function ArenaTopListWindow()
      {
         super();
         this.addUI();
      }
      
      public function show() : void
      {
         var _loc1_:ArenaMainDataProxy = AppFacade.instance.retrieveProxy(ArenaMainDataProxy.NAME) as ArenaMainDataProxy;
         var _loc2_:int = int(_loc1_.postionList.toplist.length);
         var _loc3_:int = 0;
         while(_loc3_ < 10)
         {
            if(_loc2_ - 1 >= _loc3_)
            {
               this.uiList[_loc3_].data = _loc1_.postionList.toplist[_loc3_];
            }
            else
            {
               this.uiList[_loc3_].reset();
            }
            _loc3_++;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this.removeUI();
      }
      
      public function reset() : void
      {
         this.removeUI();
      }
      
      private function addUI() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         this.skin0 = UIManager.getUISkin("waRankingTable");
         this.addChild(this.skin0);
         this.uiList = new Vector.<ArenaTopListItemUI>();
         if(Boolean(this.uiList) && this.uiList.length == 0)
         {
            _loc1_ = 10;
            _loc2_ = 0;
            while(_loc2_ < _loc1_)
            {
               this.uiList.push(new ArenaTopListItemUI());
               this.addChild(this.uiList[_loc2_]);
               this.uiList[_loc2_].x = 26;
               this.uiList[_loc2_].y = 28 * _loc2_ + 71;
               _loc2_++;
            }
         }
      }
      
      private function removeUI() : void
      {
         var _loc1_:int = int(this.uiList.length);
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            DisplayHelper.removeFromStage(this.uiList[_loc2_]);
            this.uiList[_loc2_].dispose();
            _loc2_++;
         }
         this.uiList.length = 0;
      }
   }
}

