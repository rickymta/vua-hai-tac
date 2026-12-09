package worldboat.view
{
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class BoatLvlComp extends UISprite
   {
      
      public var boatLvl:Label;
      
      public var boatAttlb:Label;
      
      public var boatDeflb:Label;
      
      public var boatHplb:Label;
      
      public var attValueLb:Label;
      
      public var defValueLb:Label;
      
      public var hpValueLb:Label;
      
      private var lvlBg:UISkin;
      
      public function BoatLvlComp(param1:Boolean = false)
      {
         super();
         this.lvlBg = UIManager.getUISkin("worldBoatStrengthenCompBg");
         this.lvlBg.width = 320;
         this.lvlBg.height = 85;
         addChild(this.lvlBg);
         this.boatLvl = new Label("",TextFormatLib.format_0xFFB932_14px);
         this.boatLvl.x = this.lvlBg.x + 20;
         this.boatLvl.y = this.lvlBg.y + 30;
         addChild(this.boatLvl);
         this.boatAttlb = new Label(Globalization.getString("worldBoatStr.7"),TextFormatLib.format_0xffed98_12px);
         if(param1)
         {
            this.boatAttlb.text = Globalization.getString("MonsterStrength.3");
         }
         this.boatAttlb.x = this.lvlBg.x + 175;
         this.boatAttlb.y = this.lvlBg.y + 13;
         addChild(this.boatAttlb);
         this.attValueLb = new Label("",TextFormatLib.format_0x00baff_12px);
         this.attValueLb.x = this.boatAttlb.x + 70;
         this.attValueLb.y = this.boatAttlb.y;
         addChild(this.attValueLb);
         if(!param1)
         {
            this.boatDeflb = new Label(Globalization.getString("worldBoatStr.8"),TextFormatLib.format_0xffed98_12px);
            this.boatDeflb.x = this.lvlBg.x + 175;
            this.boatDeflb.y = this.lvlBg.y + 33;
            addChild(this.boatDeflb);
            this.defValueLb = new Label("",TextFormatLib.format_0x00baff_12px);
            this.defValueLb.x = this.boatDeflb.x + 70;
            this.defValueLb.y = this.boatDeflb.y;
            addChild(this.defValueLb);
         }
         this.boatHplb = new Label(Globalization.getString("worldBoatStr.9"),TextFormatLib.format_0xffed98_12px);
         if(param1)
         {
            this.boatHplb.text = Globalization.getString("MonsterStrength.5");
            this.boatHplb.x = this.lvlBg.x + 175;
            this.boatHplb.y = this.lvlBg.y + 33;
         }
         else
         {
            this.boatHplb.x = this.lvlBg.x + 175;
            this.boatHplb.y = this.lvlBg.y + 53;
         }
         addChild(this.boatHplb);
         this.hpValueLb = new Label("",TextFormatLib.format_0x00baff_12px);
         this.hpValueLb.x = this.boatHplb.x + 70;
         this.hpValueLb.y = this.boatHplb.y;
         addChild(this.hpValueLb);
      }
   }
}

