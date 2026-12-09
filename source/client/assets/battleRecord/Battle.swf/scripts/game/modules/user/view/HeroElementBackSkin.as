package game.modules.user.view
{
   import game.manager.UIManager;
   import game.modules.user.view.HeroInfoBoard.HeroInfoPanelBlockBackSkin;
   import game.modules.user.view.HeroInfoBoard.HeroInfoPanelPropertyAreaSkin;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import util.Globalization;
   
   public class HeroElementBackSkin extends UISprite
   {
      
      public var bagEquipmentBackSkin:HeroInfoPanelBlockBackSkin;
      
      public function HeroElementBackSkin()
      {
         super();
         this.mouseChildren = false;
         this.mouseEnabled = false;
         this.addUI();
      }
      
      private function addUI() : void
      {
         var _loc3_:HeroInfoPanelBlockBackSkin = null;
         var _loc1_:HeroInfoPanelBlockBackSkin = new HeroInfoPanelBlockBackSkin();
         _loc1_.x = 130;
         _loc1_.y = 62;
         _loc1_.width = 450;
         _loc1_.height = 327;
         this.addChild(_loc1_);
         _loc1_.tileString = Globalization.getString("trainHero.5");
         var _loc2_:HeroInfoPanelBlockBackSkin = new HeroInfoPanelBlockBackSkin();
         _loc2_.x = 10;
         _loc2_.y = 62;
         _loc2_.width = 115;
         _loc2_.height = 411;
         this.addChild(_loc2_);
         _loc2_.tileString = Globalization.getString("copy.7");
         this.bagEquipmentBackSkin = new HeroInfoPanelBlockBackSkin();
         this.bagEquipmentBackSkin.x = 585;
         this.bagEquipmentBackSkin.y = 62;
         this.bagEquipmentBackSkin.width = 165;
         this.bagEquipmentBackSkin.height = 326;
         this.addChild(this.bagEquipmentBackSkin);
         this.bagEquipmentBackSkin.tileString = Globalization.getString("hero.10");
         _loc3_ = new HeroInfoPanelBlockBackSkin();
         _loc3_.x = 134;
         _loc3_.y = 393;
         _loc3_.width = 233;
         _loc3_.height = 80;
         this.addChild(_loc3_);
         _loc3_.tileString = Globalization.getString("hero.11");
         var _loc4_:HeroInfoPanelBlockBackSkin = new HeroInfoPanelBlockBackSkin();
         _loc4_.x = 373;
         _loc4_.y = 393;
         _loc4_.width = 368;
         _loc4_.height = 80;
         _loc4_.tileString = Globalization.getString("trainHero.21");
         this.addChild(_loc4_);
         var _loc5_:UISkin = UIManager.getUISkin("pane_normal");
         _loc5_.x = 299;
         _loc5_.y = 88;
         _loc5_.width = 273;
         _loc5_.height = 293;
         this.addChild(_loc5_);
         var _loc6_:UISkin = UIManager.getUISkin("areaBack");
         _loc6_.x = 140;
         _loc6_.y = 114;
         _loc6_.width = 158;
         _loc6_.height = 75;
         this.addChild(_loc6_);
         var _loc7_:UISkin = UIManager.getUISkin("areaBack");
         _loc7_.x = 140;
         _loc7_.y = 211;
         _loc7_.width = 158;
         _loc7_.height = 75;
         this.addChild(_loc7_);
         var _loc8_:HeroInfoPanelPropertyAreaSkin = new HeroInfoPanelPropertyAreaSkin();
         _loc8_.x = 233;
         _loc8_.y = 90;
         _loc8_.width = 65;
         _loc8_.text = Globalization.getString("hero.164");
         this.addChild(_loc8_);
         var _loc9_:HeroInfoPanelPropertyAreaSkin = new HeroInfoPanelPropertyAreaSkin();
         _loc9_.x = 233;
         _loc9_.y = 189;
         _loc9_.width = 65;
         _loc9_.text = Globalization.getString("hero.165");
         this.addChild(_loc9_);
         var _loc10_:HeroInfoPanelPropertyAreaSkin = new HeroInfoPanelPropertyAreaSkin();
         _loc10_.x = 233;
         _loc10_.y = 287;
         _loc10_.width = 65;
         _loc10_.text = Globalization.getString("hero.166");
         this.addChild(_loc10_);
         var _loc11_:UISkin = UIManager.getUISkin("herofriends_standSkin");
         _loc11_.x = 301;
         _loc11_.y = 87;
         this.addChild(_loc11_);
      }
   }
}

