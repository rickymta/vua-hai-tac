package servicechallengeworship.view
{
   import flash.display.DisplayObject;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ui.control.ClassFactory;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.list.List;
   import mmo.ui.control.list.TileList;
   import mmo.ui.control.window.PopUpWindow;
   import servicechallengeworship.compent.TreatItem;
   import servicechallengeworship.compent.TreatTopItem;
   import servicechallengeworship.mediator.ServiceChallengeWorshipTreatMediator;
   import util.Globalization;
   
   public class ServiceChallengeWorshipTreat extends PopUpWindow
   {
      
      public var topList:List;
      
      public var list:TileList;
      
      public var label1:Label;
      
      public function ServiceChallengeWorshipTreat(param1:int = 100, param2:int = 100, param3:UISkin = null, param4:Boolean = true)
      {
         var _loc5_:DisplayObject = null;
         super(750,460);
         this.setTitleImageData(UIManager.getUISkin("ServiceChallengeIcon12").bitmapData);
         this.isLive = false;
         _loc5_ = addChild(UIManager.getUISkin("group_bg"));
         _loc5_.x = 10;
         _loc5_.y = 36;
         _loc5_.width = 730;
         _loc5_.height = 185;
         _loc5_ = addChild(UIManager.getUISkin("group_bg"));
         _loc5_.x = 10;
         _loc5_.y = 230;
         _loc5_.width = 730;
         _loc5_.height = 210;
         this.topList = addChild(new List(660,18,new ClassFactory(TreatTopItem),2)) as List;
         this.topList.x = -50;
         this.topList.y = 50;
         this.topList.canFouces = false;
         this.topList.canSelected = false;
         this.list = addChild(new TileList(230,184,new ClassFactory(TreatItem),3,0,5)) as TileList;
         this.list.x = 25;
         this.list.y = 236;
         this.list.canFouces = false;
         this.list.canSelected = false;
         this.label1 = addChild(new Label(Globalization.getString("servicechallengeworship.33"))) as Label;
         this.label1.x = 306;
         this.label1.y = 410;
         this.regPureMVC();
      }
      
      private function regPureMVC() : void
      {
         var _loc1_:AppFacade = AppFacade.instance;
         _loc1_.registerMediator(new ServiceChallengeWorshipTreatMediator(ServiceChallengeWorshipTreatMediator.NAME,this));
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(ServiceChallengeWorshipTreatMediator.NAME);
         super.dispose();
      }
   }
}

