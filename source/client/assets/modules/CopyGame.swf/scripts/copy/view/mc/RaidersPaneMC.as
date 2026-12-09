package copy.view.mc
{
   import flash.display.Sprite;
   import flash.text.TextFieldAutoSize;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class RaidersPaneMC extends Sprite
   {
      
      public var txt_name:Label;
      
      public var southAreas:UIBox;
      
      public var westAreas:UIBox;
      
      public var northAreas:UIBox;
      
      public var bestAreas:UIBox;
      
      public var westBj:UISkin;
      
      public var northBj:UISkin;
      
      public var southBj:UISkin;
      
      public function RaidersPaneMC()
      {
         var _loc5_:UISkin = null;
         var _loc6_:Label = null;
         super();
         var _loc1_:UISkin = UIManager.getUISkin("text_bg");
         _loc1_.setSize(584,240);
         _loc1_.x = 0;
         _loc1_.y = 31;
         addChild(_loc1_);
         this.createbg(17,32);
         this.createbg(203,32);
         this.createbg(389,32);
         var _loc2_:UISkin = UIManager.getUISkin("text_bg");
         _loc2_.setSize(584,85);
         _loc2_.x = 0;
         _loc2_.y = 21;
         addChild(_loc2_);
         var _loc3_:UISkin = UIManager.getUISkin("title_bg");
         _loc3_.setSize(255,26);
         _loc3_.x = 183;
         _loc3_.y = 7;
         addChild(_loc3_);
         this.txt_name = new Label("",TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.txt_name.autoSize = TextFieldAutoSize.CENTER;
         this.txt_name.x = 194;
         this.txt_name.y = 10;
         this.txt_name.width = 233;
         this.txt_name.height = 22;
         addChild(this.txt_name);
         this.westAreas = this.createUIbox(18,111,1,5);
         this.southAreas = this.createUIbox(204,111,1,5);
         this.northAreas = this.createUIbox(390,111,1,5);
         this.westBj = UIManager.getUISkin("west_copy");
         this.westBj.x = 56;
         this.westBj.y = 24;
         addChild(this.westBj);
         this.southBj = UIManager.getUISkin("south_copy");
         this.southBj.x = 236;
         this.southBj.y = 33;
         addChild(this.southBj);
         this.northBj = UIManager.getUISkin("north_copy");
         this.northBj.x = 428;
         this.northBj.y = 24;
         addChild(this.northBj);
         var _loc4_:UISkin = UIManager.getUISkin("text_bg");
         _loc4_.setSize(584,64);
         _loc4_.x = 0;
         _loc4_.y = 288;
         addChild(_loc4_);
         _loc5_ = UIManager.getUISkin("title_bg_2");
         _loc5_.setSize(72,26);
         _loc5_.x = -6;
         _loc5_.y = 276;
         addChild(_loc5_);
         _loc6_ = new Label(Globalization.getString("copy.16"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         _loc6_.x = 1;
         _loc6_.y = 280;
         addChild(_loc6_);
         this.bestAreas = this.createUIbox(76,298,2,2);
      }
      
      private function createbg(param1:int, param2:int) : void
      {
         var _loc3_:UISkin = UIManager.getUISkin("formation_bg");
         _loc3_.setSize(180,216);
         _loc3_.x = param1;
         _loc3_.y = param2;
         addChild(_loc3_);
      }
      
      private function createUIbox(param1:int, param2:int, param3:int, param4:int) : UIBox
      {
         var _loc5_:UIBox = new UIBox();
         _loc5_.x = param1;
         _loc5_.y = param2;
         _loc5_.lineMaxChildrenNumber = param3;
         _loc5_.rowMaxChildrenNumber = param4;
         _loc5_.topSpace = 0;
         _loc5_.leftSpace = 0;
         _loc5_.lineSpace = 8;
         return addChild(_loc5_) as UIBox;
      }
   }
}

