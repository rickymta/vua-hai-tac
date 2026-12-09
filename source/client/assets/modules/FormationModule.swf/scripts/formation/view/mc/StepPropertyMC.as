package formation.view.mc
{
   import flash.display.Sprite;
   import flash.text.TextFormat;
   import game.data.formation.FormationData;
   import game.manager.UIManager;
   import game.xmlParsers.affix.AffixManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.createLabel;
   
   public class StepPropertyMC extends Sprite
   {
      
      public var txt_name:Label;
      
      public var txt_property:Label;
      
      private var _type:String;
      
      private var full:UISkin;
      
      public function StepPropertyMC(param1:String)
      {
         super();
         var _loc2_:UISkin = UIManager.getUISkin("bg_hero_normal");
         _loc2_.setSize(120,150);
         addChild(_loc2_);
         this._type = param1;
         this.txt_name = createLabel("",8,1,110,this,"left",TextFormatLib.format_0xFFB932_12px);
         var _loc3_:TextFormat = TextFormatLib.format_0x00FF00_12px;
         _loc3_.leading = 3;
         this.txt_property = createLabel("",8,22,110,this,"left",_loc3_,null,true);
         _loc3_.leading = 0;
      }
      
      public function setData(param1:FormationData) : void
      {
         if(this._type == "pre")
         {
            this.txt_name.text = StringUtil.substitute(Globalization.getString("formation.24"),param1.name + param1.step);
            if(param1.step == 0)
            {
               this.txt_property.htmlText = this.parseAffixInfo(param1.getStepInfoByStep(param1.step + 1),true);
            }
            else
            {
               this.txt_property.text = this.parseAffixInfo(param1.getStepInfoByStep(param1.step));
            }
         }
         else if(param1.step == param1.maxStep)
         {
            this.txt_name.text = "";
            this.txt_property.text = "";
            this.full = this.full || UIManager.getUISkin("formation_fullStep");
            this.full.x = 24;
            this.full.y = 58;
            addChild(this.full);
         }
         else
         {
            this.full && this.full.parent && removeChild(this.full) && this.full.dispose();
            this.full = null;
            this.txt_name.text = StringUtil.substitute(Globalization.getString("formation.24"),param1.name + int(param1.step + 1));
            this.txt_property.text = this.parseAffixInfo(param1.getStepInfoByStep(param1.step + 1));
         }
         if(this.txt_property.textHeight < 120)
         {
            this.txt_property.y = (120 - this.txt_property.textHeight) / 2 + 12;
         }
         else
         {
            this.txt_property.y = 22;
         }
      }
      
      private function parseAffixInfo(param1:Array, param2:Boolean = false) : String
      {
         var _loc5_:Array = null;
         if(param1 == null)
         {
            return "";
         }
         var _loc3_:int = int(param1.length);
         var _loc4_:String = "";
         var _loc6_:int = 0;
         while(_loc6_ < _loc3_)
         {
            _loc5_ = param1[_loc6_].split("|");
            _loc4_ += AffixManager.creatAffix(_loc5_[0],param2 ? 0 : Number(_loc5_[1])).print() + "\n";
            _loc6_++;
         }
         return _loc4_;
      }
   }
}

