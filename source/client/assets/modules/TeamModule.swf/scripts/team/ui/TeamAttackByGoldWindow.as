package team.ui
{
   import flash.display.DisplayObject;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.ClassFactory;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.list.TileList;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.PopUpWindow;
   import team.mediator.TeamAttackByGoldMediator;
   import util.Globalization;
   
   public class TeamAttackByGoldWindow extends PopUpWindow
   {
      
      public var expericneLabel:Label;
      
      public var expLabel:Label;
      
      public var exp:Label;
      
      public var expericne:Label;
      
      public var list:TileList;
      
      public var sc:ScrollPane;
      
      public function TeamAttackByGoldWindow(param1:int = 100, param2:int = 100, param3:UISkin = null, param4:Boolean = true)
      {
         super(200,390);
         this.isLive = false;
         this.title = Globalization.getString("Gl.69");
         var _loc5_:DisplayObject = addChild(new CtrlPaneBg(170,120,Globalization.getString("teamModule.59")));
         _loc5_.x = 10;
         _loc5_.y = 30;
         var _loc6_:UISkin = addChild(UIManager.getUISkin("text_bg")) as UISkin;
         _loc6_.width = 155;
         _loc6_.height = 22;
         _loc6_.x = 10;
         _loc6_.y = 73;
         var _loc7_:UISkin = addChild(UIManager.getUISkin("text_bg")) as UISkin;
         _loc7_.width = 155;
         _loc7_.height = 22;
         _loc7_.x = 10;
         _loc7_.y = 100;
         this.expericneLabel = addChild(new Label(Globalization.getString("teamModule.60"),TextFormatLib.format_0xFFB932_14px_songti)) as Label;
         this.expericneLabel.x = 20;
         this.expericneLabel.y = 74;
         this.expLabel = addChild(new Label(Globalization.getString("teamModule.61"),TextFormatLib.format_0xFFB932_14px_songti)) as Label;
         this.expLabel.x = 20;
         this.expLabel.y = 100;
         this.exp = addChild(new Label("",null)) as Label;
         this.exp.x = 95;
         this.exp.y = 74;
         this.expericne = addChild(new Label("",null)) as Label;
         this.expericne.x = 95;
         this.expericne.y = 100;
         var _loc8_:DisplayObject = addChild(new CtrlPaneBg(170,220,Globalization.getString("teamModule.62")));
         _loc8_.x = 10;
         _loc8_.y = 155;
         this.list = addChild(new TileList(55,55,new ClassFactory(TeamMopupAttackItem),3,1,1)) as TileList;
         this.sc = addChild(new ScrollPane(55 * 3,55 * 3)) as ScrollPane;
         this.sc.addToPane(this.list);
         this.sc.x = 15;
         this.sc.y = 180;
         this.list.canFouces = false;
         this.list.canSelected = false;
         AppFacade.instance.registerMediator(new TeamAttackByGoldMediator(this));
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(TeamAttackByGoldMediator.NAME);
         super.dispose();
      }
   }
}

