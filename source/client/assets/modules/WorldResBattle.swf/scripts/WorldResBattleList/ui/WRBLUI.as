package WorldResBattleList.ui
{
   import flash.display.Sprite;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import util.Globalization;
   
   public class WRBLUI extends Sprite
   {
      
      public var weekUIs:Array;
      
      public var lblStart1:Label;
      
      public var lblStart2:Label;
      
      public var lblResidue1:Label;
      
      public var lblResidue2:Label;
      
      public var roundListContaier:Sprite;
      
      public var lblZanwugonghuiziyuanzhan:Label;
      
      public function WRBLUI()
      {
         super();
         this.lblZanwugonghuiziyuanzhan = new Label(Globalization.getString("worldResBattle.2"),TextFormatLib.format_0xFFFFFF_12px);
         this.lblZanwugonghuiziyuanzhan.x = 210;
         this.lblZanwugonghuiziyuanzhan.y = 240;
         this.lblZanwugonghuiziyuanzhan.visible = false;
         addChild(this.lblZanwugonghuiziyuanzhan);
         var _loc1_:Sprite = new Sprite();
         _loc1_.x = 10;
         _loc1_.y = 30;
         addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("board_bg");
         _loc2_.width = 490;
         _loc2_.height = 68;
         _loc1_.addChild(_loc2_);
         var _loc3_:UISkin = UIManager.getUISkin("monday");
         _loc3_.x = 25;
         _loc3_.y = 15;
         _loc1_.addChild(_loc3_);
         var _loc4_:UISkin = UIManager.getUISkin("tuesday");
         _loc4_.x = 25;
         _loc4_.y = 15;
         _loc1_.addChild(_loc4_);
         var _loc5_:UISkin = UIManager.getUISkin("wednesday");
         _loc5_.x = 25;
         _loc5_.y = 15;
         _loc1_.addChild(_loc5_);
         var _loc6_:UISkin = UIManager.getUISkin("thursday");
         _loc6_.x = 25;
         _loc6_.y = 15;
         _loc1_.addChild(_loc6_);
         var _loc7_:UISkin = UIManager.getUISkin("friday");
         _loc7_.x = 25;
         _loc7_.y = 15;
         _loc1_.addChild(_loc7_);
         var _loc8_:UISkin = UIManager.getUISkin("saturday");
         _loc8_.x = 25;
         _loc8_.y = 15;
         _loc1_.addChild(_loc8_);
         var _loc9_:UISkin = UIManager.getUISkin("sunday");
         _loc9_.x = 25;
         _loc9_.y = 15;
         _loc1_.addChild(_loc9_);
         this.weekUIs = [_loc9_,_loc3_,_loc4_,_loc5_,_loc6_,_loc7_,_loc8_];
         this.hideAllWeekUI();
         var _loc10_:UISkin = UIManager.getUISkin("split_line2");
         _loc10_.x = 138;
         _loc10_.y = 32;
         _loc10_.width = 333;
         _loc1_.addChild(_loc10_);
         var _loc11_:Label = new Label(Globalization.getString("worldResBattle.3"),TextFormatLib.format_0xFFED89_12px);
         _loc11_.x = 140;
         _loc11_.y = 10;
         _loc1_.addChild(_loc11_);
         this.lblStart1 = new Label("",TextFormatLib.format_0x00a8ff_12px);
         this.lblStart1.x = 235;
         this.lblStart1.y = 10;
         this.lblStart1.text = "19:00";
         _loc1_.addChild(this.lblStart1);
         var _loc12_:Label = new Label(Globalization.getString("worldResBattle.4"),TextFormatLib.format_0xFFED89_12px);
         _loc12_.x = 315;
         _loc12_.y = 10;
         _loc1_.addChild(_loc12_);
         this.lblResidue1 = new Label("",TextFormatLib.format_0x00a8ff_12px);
         this.lblResidue1.x = 410;
         this.lblResidue1.y = 10;
         _loc1_.addChild(this.lblResidue1);
         var _loc13_:Label = new Label(Globalization.getString("worldResBattle.5"),TextFormatLib.format_0xFFED89_12px);
         _loc13_.x = 140;
         _loc13_.y = 35;
         _loc1_.addChild(_loc13_);
         this.lblStart2 = new Label("",TextFormatLib.format_0x00a8ff_12px);
         this.lblStart2.x = 235;
         this.lblStart2.y = 35;
         this.lblStart2.text = "19:20";
         _loc1_.addChild(this.lblStart2);
         var _loc14_:Label = new Label(Globalization.getString("worldResBattle.4"),TextFormatLib.format_0xFFED89_12px);
         _loc14_.x = 315;
         _loc14_.y = 35;
         _loc1_.addChild(_loc14_);
         this.lblResidue2 = new Label("",TextFormatLib.format_0x00a8ff_12px);
         this.lblResidue2.x = 410;
         this.lblResidue2.y = 35;
         _loc1_.addChild(this.lblResidue2);
         var _loc15_:UISkin = UIManager.getUISkin("group_bg");
         _loc15_.x = 10;
         _loc15_.y = 100;
         _loc15_.width = 490;
         _loc15_.height = 325;
         addChild(_loc15_);
         this.roundListContaier = new Sprite();
         this.roundListContaier.y = -77;
         addChild(this.roundListContaier);
         var _loc16_:ScrollPane = new ScrollPane(475,305);
         _loc16_.addToPane(this.roundListContaier);
         _loc16_.x = 20;
         _loc16_.y = 110;
         addChild(_loc16_);
      }
      
      public function hideAllWeekUI() : void
      {
         var _loc1_:UISkin = null;
         for each(_loc1_ in this.weekUIs)
         {
            _loc1_.visible = false;
         }
      }
   }
}

