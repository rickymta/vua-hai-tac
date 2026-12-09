package teamguildchallenge.view
{
   import flash.display.DisplayObject;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.ClassFactory;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.list.TileList;
   import mmo.ui.control.window.PopUpWindow;
   import teamguildchallenge.mediator.TeamChallengeChangeOrderMediator;
   import util.Globalization;
   
   public class TeamChallengeChangeOrderWindow extends PopUpWindow
   {
      
      public static const NAME:String = "teamguildchallenge.view.TeamChallengeChangeOrderWindow";
      
      public var list:TileList;
      
      public var btn:Button;
      
      public var cancleBtn:Button;
      
      public function TeamChallengeChangeOrderWindow(param1:int = 100, param2:int = 100, param3:UISkin = null, param4:Boolean = true)
      {
         var _loc5_:DisplayObject = null;
         super(360,250,param3,param4);
         addChild(_loc5_ = UIManager.getUISkin("pane_bg_light"));
         (_loc5_ as UISkin).setSize(340,200);
         _loc5_.x = 10;
         _loc5_.y = 30;
         addChild(this.list = new TileList(104,145,new ClassFactory(TeamChallengeChangeOrderItem),3));
         this.list.x = 20;
         this.list.y = 50;
         this.list.canFouces = this.list.canSelected = false;
         addChild(this.btn = new Button(Globalization.getString("Globalization.37"),TextFormatLib.format_0xFFED89_12px,80));
         this.btn.x = 75;
         this.btn.y = 195;
         addChild(this.cancleBtn = new Button(Globalization.getString("Globalization.38"),TextFormatLib.format_0xFFED89_12px,80));
         this.cancleBtn.x = 195;
         this.cancleBtn.y = this.btn.y;
         AppFacade.instance.registerMediator(new TeamChallengeChangeOrderMediator(this));
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(TeamChallengeChangeOrderMediator.NAME);
      }
   }
}

