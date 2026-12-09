package blacksmith.mc
{
   import blacksmith.xmlParser.PotentialityManager;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.text.TextFormat;
   import game.items.framework.items.Equipment;
   import game.items.framework.templates.Template_Equipment;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.stringformat.StringFormatter;
   import mmo.ext.color.ColorLib;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.text.RichTextArea;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class RefreshUI extends Sprite
   {
      
      public var left_name_txt:Label;
      
      public var left_icon_ldr:Icon;
      
      public var left_potential_txt:Label;
      
      public var left_potentialList_txt:Label;
      
      public var left_reinforce_txt:Label;
      
      public var left_value_txt:Label;
      
      public var right_name_txt:Label;
      
      public var right_icon_ldr:Icon;
      
      public var right_potential_txt:Label;
      
      public var right_potentialList_txt:Label;
      
      public var addtion_potentialList_txt:RichTextArea;
      
      public var max_potentialList_txt:Label;
      
      public var right_reinforce_txt:Label;
      
      public var right_value_txt:Label;
      
      public var null_MC:UISkin;
      
      public var disable_MC:Sprite;
      
      private var _effect:MovieClip;
      
      private var _nowEddect:MovieClip;
      
      public var refresh_btn:Button;
      
      public var getIt_btn:Button;
      
      public var left_quality_pos:Sprite;
      
      public var right_quality_pos:Sprite;
      
      public function RefreshUI()
      {
         super();
         this.null_MC = UIManager.getUISkin("question_blue");
         this.null_MC.x = 265;
         this.null_MC.y = 134;
         addChild(this.null_MC);
         this.disable_MC = new Sprite();
         this.disable_MC.addChild(UIManager.getUISkin("disable"));
         var _loc1_:Label = new Label(Globalization.getString("blackSmith.5"),TextFormatLib.red_12px,[]);
         _loc1_.textColor = ColorLib.color_red_0xFF0000;
         _loc1_.y = 60;
         this.disable_MC.addChild(_loc1_);
         this.disable_MC.x = 265;
         this.disable_MC.y = 134;
         addChild(this.disable_MC);
         this.left_name_txt = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.left_name_txt.autoSize = "right";
         this.left_name_txt.x = 3;
         this.left_name_txt.y = 36;
         this.left_name_txt.width = 100;
         addChild(this.left_name_txt);
         this.left_quality_pos = new Sprite();
         this.left_quality_pos.x = 73;
         this.left_quality_pos.y = 62;
         addChild(this.left_quality_pos);
         this.left_icon_ldr = new Icon();
         this.left_icon_ldr.setMask(48,48);
         this.left_icon_ldr.x = 73;
         this.left_icon_ldr.y = 62;
         addChild(this.left_icon_ldr);
         var _loc2_:UISkin = UIManager.getUISkin("slot_mask");
         _loc2_.x = 73;
         _loc2_.y = 62;
         addChild(_loc2_);
         this.left_potential_txt = new Label("",TextFormatLib.format_0xFFB932_12px,[]);
         this.left_potential_txt.x = 19;
         this.left_potential_txt.y = 118;
         this.left_potential_txt.textColor = ColorLib.purple;
         addChild(this.left_potential_txt);
         var _loc3_:TextFormat = TextFormatLib.format_0x00FF00_12px;
         _loc3_.leading = 4;
         this.left_potentialList_txt = new Label("",_loc3_,[FilterLib.glow_0x272727]);
         _loc3_.leading = 0;
         this.left_potentialList_txt.x = 36;
         this.left_potentialList_txt.y = 142;
         this.left_potentialList_txt.textColor = ColorLib.purple;
         addChild(this.left_potentialList_txt);
         this.right_name_txt = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.right_name_txt.autoSize = "right";
         this.right_name_txt.x = 205;
         this.right_name_txt.y = 36;
         this.right_name_txt.width = 100;
         addChild(this.right_name_txt);
         this.right_quality_pos = new Sprite();
         this.right_quality_pos.x = 294;
         this.right_quality_pos.y = 62;
         addChild(this.right_quality_pos);
         this.right_icon_ldr = new Icon();
         this.right_icon_ldr.setMask(48,48);
         this.right_icon_ldr.x = 294;
         this.right_icon_ldr.y = 62;
         addChild(this.right_icon_ldr);
         _loc2_ = UIManager.getUISkin("slot_mask");
         _loc2_.x = 294;
         _loc2_.y = 62;
         addChild(_loc2_);
         this.right_potential_txt = new Label("",TextFormatLib.format_0xFFB932_12px,[]);
         this.right_potential_txt.x = 213;
         this.right_potential_txt.y = 118;
         this.right_potential_txt.textColor = ColorLib.purple;
         addChild(this.right_potential_txt);
         _loc3_ = TextFormatLib.format_0x00FF00_12px;
         _loc3_.leading = 4;
         this.right_potentialList_txt = new Label("",_loc3_,[FilterLib.glow_0x272727]);
         _loc3_.leading = 0;
         this.right_potentialList_txt.x = 218;
         this.right_potentialList_txt.y = 142;
         this.right_potentialList_txt.textColor = ColorLib.purple;
         addChild(this.right_potentialList_txt);
         this.addtion_potentialList_txt = new RichTextArea(60,110);
         this.addtion_potentialList_txt.configXML = <root>
													<icon iconUrl='arrow_red' iconType="uiSkin" iconStr=":]"/>
													<icon iconUrl='arrow_green' iconType="uiSkin" iconStr=":)"/>
												  </root>;
         this.addtion_potentialList_txt.x = 321;
         this.addtion_potentialList_txt.y = 142;
         this.addtion_potentialList_txt.textField.multiline = true;
         addChild(this.addtion_potentialList_txt);
         var _loc4_:TextFormat = TextFormatLib.format_0xFF0000_12px;
         _loc4_.leading = 4;
         this.max_potentialList_txt = new Label("",_loc4_,[FilterLib.glow_0x272727]);
         _loc4_.leading = 0;
         this.max_potentialList_txt.x = 359;
         this.max_potentialList_txt.y = 142;
         addChild(this.max_potentialList_txt);
         this.refresh_btn = new Button(Globalization.getString("blackSmith.6"),TextFormatLib.format_0xFFB932_12px,72);
         this.refresh_btn.setToolTip(Globalization.getString("blackSmith.7"));
         this.refresh_btn.x = 139;
         this.refresh_btn.y = 320;
         this.refresh_btn.enabled = false;
         addChild(this.refresh_btn);
         this.getIt_btn = new Button(Globalization.getString("blackSmith.8"),TextFormatLib.format_0xFFB932_12px,68,UIManager.getMultiUISkin("btn_topMenu"));
         this.getIt_btn.setToolTip(Globalization.getString("blackSmith.9"));
         this.getIt_btn.setTextOffset(0,-2);
         this.getIt_btn.x = 276;
         this.getIt_btn.y = 220;
         this.getIt_btn.enabled = false;
         addChild(this.getIt_btn);
         this.left_reinforce_txt = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.left_reinforce_txt.x = 106;
         this.left_reinforce_txt.y = 36;
         addChild(this.left_reinforce_txt);
         this.right_reinforce_txt = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.right_reinforce_txt.x = 310;
         this.right_reinforce_txt.y = 36;
         addChild(this.right_reinforce_txt);
         this.left_value_txt = new Label("",TextFormatLib.format_verdana_0x00a8ff_12px,[FilterLib.glow_0x272727]);
         this.left_value_txt.x = 72;
         this.left_value_txt.y = 100;
         addChild(this.left_value_txt);
         this.right_value_txt = new Label("",TextFormatLib.format_verdana_0x00a8ff_12px,[FilterLib.glow_0x272727]);
         this.right_value_txt.x = 262;
         this.right_value_txt.y = 100;
         addChild(this.right_value_txt);
      }
      
      public function setLeft(param1:Equipment, param2:int) : void
      {
         this.left_icon_ldr.setData(UrlManager.getItemImgUrl(param1.itemSmall));
         if(param1.template is Template_Equipment && Template_Equipment(param1.template).suit_id > 0)
         {
            this.addEffect();
         }
         else if(this._effect)
         {
            this._effect.gotoAndStop(1);
            this._effect.parent && this._effect.parent.removeChild(this._effect);
            this._effect = null;
         }
         if(this.left_quality_pos.numChildren)
         {
            this.left_quality_pos.removeChildAt(0);
         }
         this.left_quality_pos.addChild(Slot.getQualityBorder(param1.quality));
         this.left_name_txt.htmlText = param1.name;
         this.left_reinforce_txt.text = "+" + param1.reinforce_level;
         var _loc3_:* = param1.potentiality;
         this.left_potential_txt.htmlText = StringFormatter.format({
            "max":param2,
            "potentiality":_loc3_
         },StringFormatter.MODE_REFRESH_POTENTIAL);
         this.left_potentialList_txt.htmlText = StringFormatter.format(param1.potentiality,StringFormatter.MODE_REFRESH_POTENTIAL_LIST);
         this.refresh_btn.enabled = param1.canRefresh();
      }
      
      public function addEffect() : void
      {
         if(this._effect)
         {
            this._effect.gotoAndStop(1);
            this._effect.parent && this._effect.parent.removeChild(this._effect);
            this._effect = null;
         }
         this._effect = AssetManager.getMc("QulityZhuangbei");
         this._effect.mouseChildren = false;
         this._effect.mouseEnabled = false;
         if(this._effect)
         {
            this._effect.gotoAndPlay(1);
            this._effect.x = 100;
            this._effect.y = 84;
            this.addChild(this._effect);
         }
      }
      
      public function setRight(param1:Equipment, param2:int, param3:Boolean, param4:int) : void
      {
         var _loc5_:* = undefined;
         var _loc6_:String = null;
         this.getIt_btn.enabled = param3 ? Boolean(param1.potentiality_rand_refresh) : Boolean(param1.potentiality_fixed_refresh);
         if(!this.getIt_btn.enabled)
         {
            this.clearRight();
         }
         this.right_icon_ldr.setData(UrlManager.getItemImgUrl(param1.itemSmall));
         if(param1.template is Template_Equipment && Template_Equipment(param1.template).suit_id > 0)
         {
            this.addNowEffect();
         }
         else if(this._nowEddect)
         {
            this._nowEddect.gotoAndStop(1);
            this._nowEddect.parent && this._nowEddect.parent.removeChild(this._nowEddect);
            this._nowEddect = null;
         }
         if(this.right_quality_pos.numChildren)
         {
            this.right_quality_pos.removeChildAt(0);
         }
         this.right_quality_pos.addChild(Slot.getQualityBorder(param1.quality));
         this.right_name_txt.htmlText = param1.name;
         this.right_reinforce_txt.text = "+" + param1.reinforce_level;
         if(param3)
         {
            _loc5_ = param1.potentiality_rand_refresh;
            this.addtion_potentialList_txt.clear();
            this.max_potentialList_txt.htmlText = "";
         }
         else
         {
            _loc5_ = param1.potentiality;
            _loc6_ = StringFormatter.format({
               "add":param1.potentiality_add_refresh,
               "src":param1.potentiality_fixed_refresh
            },StringFormatter.MODE_REFRESH_POTENTIAL_ADDTION_LIST);
            this.addtion_potentialList_txt.richText = _loc6_;
            this.freshMaxPotentialList(param1,param4);
         }
         if(!Template_Equipment(param1.template).randomPropertyRefreshable)
         {
            this.disable_MC.visible = true;
            this.refresh_btn.enabled = false;
         }
         else
         {
            this.null_MC.visible = _loc5_ == null;
            this.refresh_btn.enabled = true;
            this.disable_MC.visible = false;
         }
         this.right_potential_txt.htmlText = StringFormatter.format({
            "max":param2,
            "potentiality":_loc5_
         },StringFormatter.MODE_REFRESH_POTENTIAL);
         this.right_potentialList_txt.htmlText = StringFormatter.format(_loc5_,StringFormatter.MODE_REFRESH_POTENTIAL_LIST);
      }
      
      public function addNowEffect() : void
      {
         if(this._nowEddect)
         {
            this._nowEddect.gotoAndStop(1);
            this._nowEddect.parent && this._nowEddect.parent.removeChild(this._nowEddect);
            this._nowEddect = null;
         }
         this._nowEddect = AssetManager.getMc("QulityZhuangbei");
         this._nowEddect.mouseChildren = false;
         this._nowEddect.mouseEnabled = false;
         if(this._nowEddect)
         {
            this._nowEddect.gotoAndPlay(1);
            this._nowEddect.x = 319;
            this._nowEddect.y = 84;
            this.addChild(this._nowEddect);
         }
      }
      
      public function freshMaxPotentialList(param1:Equipment, param2:int) : void
      {
         var _loc4_:String = null;
         var _loc5_:int = 0;
         var _loc3_:String = "";
         for(_loc4_ in param1.potentiality)
         {
            _loc5_ = PotentialityManager.getInstance().getPotentialityMaxValue(Template_Equipment(param1.template).randomPotentialityID,param2,int(_loc4_));
            _loc3_ += StringUtil.substitute(Globalization.getString("blackSmith.25") + "\n",_loc5_);
         }
         this.max_potentialList_txt.htmlText = _loc3_;
      }
      
      public function clearLeft() : void
      {
         this.left_icon_ldr.clear();
         if(this.left_quality_pos.numChildren)
         {
            this.left_quality_pos.removeChildAt(0);
         }
         this.left_reinforce_txt.text = "";
         this.left_name_txt.htmlText = "";
         this.left_potential_txt.htmlText = "";
         this.left_potentialList_txt.htmlText = "";
         this.refresh_btn.enabled = false;
         if(this._effect)
         {
            this._effect.gotoAndStop(1);
            this._effect.parent && this._effect.parent.removeChild(this._effect);
            this._effect = null;
         }
      }
      
      public function clearRight() : void
      {
         this.right_icon_ldr.clear();
         if(this.right_quality_pos.numChildren)
         {
            this.right_quality_pos.removeChildAt(0);
         }
         if(this._nowEddect)
         {
            this._nowEddect.gotoAndStop(1);
            this._nowEddect.parent && this._nowEddect.parent.removeChild(this._nowEddect);
            this._nowEddect = null;
         }
         this.right_reinforce_txt.text = "";
         this.right_name_txt.htmlText = "";
         this.right_potential_txt.htmlText = "";
         this.right_potentialList_txt.htmlText = "";
         this.addtion_potentialList_txt.clear();
         this.getIt_btn.enabled = false;
         this.null_MC.visible = false;
         this.disable_MC.visible = false;
      }
   }
}

