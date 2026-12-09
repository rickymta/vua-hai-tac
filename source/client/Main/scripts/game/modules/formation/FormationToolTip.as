package game.modules.formation
{
   import game.data.MainData;
   import game.data.formation.FormationData;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.manager.UIManager;
   import game.xmlParsers.affix.AffixManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.customTooltip.AbToolTipContainer;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.createLabel;
   
   public class FormationToolTip extends AbToolTipContainer
   {
      
      private var fName:Label;
      
      private var des_txt:Label;
      
      private var step_txt:Label;
      
      private var step_info:Label;
      
      public function FormationToolTip(param1:UISkin = null)
      {
         super(UIManager.getUISkin("info_bg"));
         resizeBackGroundSize(120,200);
      }
      
      override public function show(param1:Object = null) : void
      {
         var _loc3_:int = 0;
         var _loc4_:Label = null;
         var _loc5_:Array = null;
         var _loc6_:int = 0;
         var _loc7_:String = null;
         var _loc8_:Array = null;
         var _loc9_:int = 0;
         if(this.fName == null)
         {
            this.fName = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
            this.fName.x = 4;
            this.fName.y = 7;
            this.addChild(this.fName);
         }
         this.fName.text = FormationData(param1).name + "  Lv." + param1.level;
         var _loc2_:UISkin = UIManager.getUISkin("split_line2");
         _loc2_.x = 4;
         _loc2_.y = 30;
         _loc2_.width = 100;
         addChild(_loc2_);
         if(this.des_txt == null)
         {
            this.des_txt = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727],true);
            this.des_txt.x = 4;
            this.des_txt.y = 35;
            this.des_txt.multiline = true;
            this.des_txt.wordWrap = true;
            this.des_txt.width = 100;
            this.addChild(this.des_txt);
         }
         this.des_txt.text = FormationData(param1).desc;
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step51))
         {
            _loc3_ = this.des_txt.y + this.des_txt.textHeight + 5;
            _loc4_ = createLabel(Globalization.getString("formation.39"),4,_loc3_,0,this,"left",TextFormatLib.format_0xFFFFFF_12px);
            this.step_txt = new Label(StringUtil.substitute(Globalization.getString("formation.24"),FormationData(param1).step),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727],true);
            this.step_txt.x = 4 + _loc4_.textWidth;
            this.step_txt.y = _loc3_;
            this.step_txt.width = 100;
            this.addChild(this.step_txt);
            this.step_info = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727],true);
            this.step_info.x = 4;
            this.step_info.y = _loc3_ + 18;
            this.step_info.multiline = true;
            this.step_info.width = 110;
            this.addChild(this.step_info);
            _loc5_ = FormationData(param1).getStepInfoByStep(FormationData(param1).step);
            _loc6_ = int(_loc5_.length);
            _loc7_ = "";
            _loc9_ = 0;
            while(_loc9_ < _loc6_)
            {
               _loc8_ = _loc5_[_loc9_].split("|");
               _loc7_ += AffixManager.creatAffix(_loc8_[0],_loc8_[1]).print() + "\n";
               _loc9_++;
            }
            this.step_info.htmlText = _loc7_;
            resizeBackGroundSize(120,this.step_info.y + this.step_info.textHeight + 10);
         }
         else
         {
            resizeBackGroundSize(120,this.des_txt.y + this.des_txt.textHeight + 10);
         }
      }
   }
}

