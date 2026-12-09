package servicechallengeworship.view
{
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import servicechallengeworship.util.IconSlotWorld;
   import servicechallengeworship.util.LittleFormationComp;
   import util.Globalization;
   
   public class ChampFormationWin extends PopUpWindow
   {
      
      public static const NAME:String = "ChampFormationWin";
      
      public var kunanInfoPane:LittleFormationComp;
      
      public var formatArr:Object;
      
      private var starter:IconSlotWorld;
      
      private var ender:IconSlotWorld;
      
      public var formationNameLb:Label;
      
      public function ChampFormationWin()
      {
         super(395,370);
         isLive = false;
         setTitleImageData(UIManager.getUISkin("champFormation").bitmapData,-10);
         this.initUI();
         closeEffect = false;
      }
      
      private function initUI() : void
      {
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.x = 10;
         _loc1_.y = 35;
         _loc1_.setSize(360,300);
         addChild(_loc1_);
         this.kunanInfoPane = new LittleFormationComp();
         this.kunanInfoPane.y = 30;
         this.kunanInfoPane.x = 20;
         addChild(this.kunanInfoPane);
         this.formationNameLb = new Label("",TextFormatLib.format_0x00FF00_12px);
         this.formationNameLb.x = 30;
         this.formationNameLb.y = 300;
         addChild(this.formationNameLb);
         var _loc2_:Label = new Label(Globalization.getString("peeknessFight.31"),TextFormatLib.format_0xffed89_12px);
         _loc2_.x = 30;
         _loc2_.y = 340;
         addChild(_loc2_);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
      }
      
      override public function close() : void
      {
         super.close();
      }
      
      public function setBossHeroFormationInfo(param1:Object, param2:String) : void
      {
         var formationId:String = null;
         var curFormationName:String = null;
         var data:Object = param1;
         var champName:String = param2;
         this.kunanInfoPane.setBossData(data.arrHero,data.fightForce,data.curDay,champName,data.leftChallengeTime,data.show_info,true);
         formationId = data.formation;
         curFormationName = XmlManager.getXml("formation").children().(@id == formationId).attribute("name");
         this.formationNameLb.text = StringUtil.substitute(Globalization.getString("peeknessFight.32"),curFormationName);
      }
   }
}

