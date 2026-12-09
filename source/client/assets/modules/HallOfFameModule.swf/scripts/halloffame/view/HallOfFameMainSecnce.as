package halloffame.view
{
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.module.IModulePart;
   import halloffame.mediator.HallOfFameMediator;
   import halloffame.util.HallOfFameGroupComp;
   import halloffame.util.HallOfFameRankList;
   import mmo.Core;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   
   public class HallOfFameMainSecnce extends UISprite implements IModulePart
   {
      
      public var showHandler:Function;
      
      public var closeHandler:Function;
      
      public var backBtn:ImgButton;
      
      private var myCampLb:Label;
      
      private var todayCheerNum:Label;
      
      private var buttonContainer:UISprite;
      
      public var hallOfFameGroup:HallOfFameGroupComp;
      
      public var rankListComp:HallOfFameRankList;
      
      public function HallOfFameMainSecnce()
      {
         super();
         this.isLive = false;
         var _loc1_:UISkin = UIManager.getUISkin("mainPeakKingBg");
         addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("hallOfFameTitle");
         addChild(_loc2_);
         _loc2_.x = 525;
         _loc2_.y = 15;
         this.initUI();
         AppFacade.instance.registerMediator(new HallOfFameMediator(this));
      }
      
      private function initUI() : void
      {
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.width = 750;
         _loc1_.height = 475;
         _loc1_.x = 270;
         _loc1_.y = 90;
         addChild(_loc1_);
         this.buttonContainer = new UISprite();
         this.buttonContainer.y = 4;
         addChild(this.buttonContainer);
         this.backBtn = new ImgButton(UIManager.getMultiUISkin("btn_back"));
         this.buttonContainer.addChild(this.backBtn);
         this.buttonContainer.x = Core.stgW - this.buttonContainer.width;
         this.hallOfFameGroup = new HallOfFameGroupComp();
         this.hallOfFameGroup.y = 300;
         this.hallOfFameGroup.x = 300;
         addChild(this.hallOfFameGroup);
         this.rankListComp = new HallOfFameRankList();
         this.rankListComp.x = 1028;
         this.rankListComp.y = 135;
         addChild(this.rankListComp);
      }
      
      public function show(param1:Object) : void
      {
         this.showHandler(param1);
      }
      
      public function close() : void
      {
         this.hallOfFameGroup.dispose();
         this.rankListComp.dispose();
      }
      
      override public function dispose() : void
      {
         this.close();
         AppFacade.instance.removeMediator(HallOfFameMediator.NAME);
         super.dispose();
      }
      
      public function stageResize() : void
      {
         this.buttonContainer.x = Core.stgW - this.buttonContainer.width;
      }
   }
}

