package pet.mvc.view.petInfo
{
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.pet.PetData;
   import game.items.ItemQualityInfo;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.progressBar.ProgressBar;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.text.RichTextArea;
   import mmo.utils.Guid;
   import mx.utils.StringUtil;
   import pet.mvc.mc.FishRadio;
   import pet.mvc.mc.PetQualityFuMc;
   import util.ChineseString;
   import util.Globalization;
   
   public class PetQualityReiforceWin extends UISprite
   {
      
      public static const FRESH_QUALITY:String = "freshPetQuality";
      
      public static const ROLLBACK_FRESH:String = "rollBackFresh";
      
      public static const COMMIT_FRESH:String = "commitFresh";
      
      public var qualityInfo:PetQualityFuMc;
      
      public var txt_num:Label;
      
      private var radioBox:UISprite;
      
      private var scrollPane:ScrollPane;
      
      private var btn_fresh:Button;
      
      private var btn_save:Button;
      
      private var btn_tihuan:Button;
      
      private var selectedReinforceTempID:int;
      
      public function PetQualityReiforceWin()
      {
         super();
         this.qualityInfo = new PetQualityFuMc();
         this.qualityInfo.x = -50;
         this.qualityInfo.y = -10;
         addChild(this.qualityInfo);
         var _loc1_:UISkin = UIManager.getUISkin("descBorder");
         _loc1_.setSize(200,205);
         _loc1_.x -= 45;
         _loc1_.y += 170;
         addChild(_loc1_);
         var _loc2_:Label = new Label(Globalization.getString("petSys.9"),TextFormatLib.format_0xEBCE82_12px_s,[FilterLib.glow_0x272727]);
         _loc2_.autoSize = "left";
         _loc2_.x = -42;
         _loc2_.y = 170;
         _loc2_.width = 230;
         addChild(_loc2_);
         this.txt_num = new Label("",TextFormatLib.format_0xFFB932_12px_songti,[FilterLib.glow_0x272727]);
         this.txt_num.autoSize = "left";
         this.txt_num.x = 0;
         this.txt_num.y = 195;
         addChild(this.txt_num);
         this.scrollPane = new ScrollPane(193,110);
         this.scrollPane.x = -38;
         this.scrollPane.y = 230;
         addChild(this.scrollPane);
         this.radioBox = new UISprite();
         this.scrollPane.addToPane(this.radioBox);
         this.btn_save = new Button(Globalization.getString("petSys.7"),TextFormatLib.format_0xFFB932_12px,60,UIManager.getMultiUISkin("btn_topMenu"));
         this.btn_save.visible = false;
         this.btn_save.setToolTip(Globalization.getString("petSys.55"));
         addChild(this.btn_save);
         this.btn_tihuan = new Button(Globalization.getString("petSys.8"),TextFormatLib.format_0xFFB932_12px,60,UIManager.getMultiUISkin("btn_topMenu"));
         this.btn_tihuan.visible = false;
         addChild(this.btn_tihuan);
         this.btn_fresh = new Button(Globalization.getString("petSys.6"),TextFormatLib.format_0xFFB932_12px,80,UIManager.getMultiUISkin("btn_topMenu"));
         this.btn_fresh.enabled = false;
         this.btn_tihuan.setToolTip(Globalization.getString("petSys.56"));
         addChild(this.btn_fresh);
         this.btn_save.x = -10;
         this.btn_tihuan.x = this.btn_save.x + this.btn_save.width + 20;
         this.btn_fresh.x = this.btn_save.x + this.btn_tihuan.x + this.btn_tihuan.width - this.btn_fresh.width >> 1;
         this.btn_fresh.y = this.btn_tihuan.y = this.btn_save.y = 350;
         this.btn_save.addEventListener(MouseEvent.CLICK,this.saveHandler);
         this.btn_tihuan.addEventListener(MouseEvent.CLICK,this.tihuanHandler);
         this.btn_fresh.addEventListener(MouseEvent.CLICK,this.freshHandler);
      }
      
      private function tihuanHandler(param1:MouseEvent) : void
      {
         dispatchEvent(new Event(COMMIT_FRESH));
      }
      
      private function saveHandler(param1:MouseEvent) : void
      {
         dispatchEvent(new Event(ROLLBACK_FRESH));
      }
      
      private function freshHandler(param1:MouseEvent) : void
      {
         dispatchEvent(new DataEvent(FRESH_QUALITY,false,false,this.selectedReinforceTempID.toString()));
      }
      
      public function createRadioGroups(param1:Array) : void
      {
         var _loc5_:Object = null;
         var _loc6_:FishRadio = null;
         var _loc2_:int = int(param1.length);
         var _loc3_:String = Guid.getUID();
         this.btn_fresh.enabled = _loc2_ > 0;
         this.radioBox.clearAllChild(this.radioBox);
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            _loc5_ = param1[_loc4_];
            _loc6_ = new FishRadio(UIManager.getUISkin("pet_radio_yu"),_loc5_.name,TextFormatLib.format_0xebce82_12px,TextFormatLib.format_0xb9975b_12,_loc3_);
            _loc6_.setCost(StringUtil.substitute(Globalization.getString("petSys.17"),this.localValue(_loc5_.item_num)));
            _loc6_.setToolTip(_loc5_.info);
            _loc6_.name = _loc5_.itemTemplateID.toString();
            _loc6_.y = (_loc6_.height + 5) * _loc4_;
            this.radioBox.addChild(_loc6_);
            _loc6_.addEventListener(MouseEvent.CLICK,this.selectRadioHandler);
            if(_loc4_ == 0)
            {
               _loc6_.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
            }
            _loc4_++;
         }
      }
      
      public function updateRadioInfoByTempID(param1:int, param2:int) : void
      {
         FishRadio(this.radioBox.getChildByName(param1.toString())).setCost(StringUtil.substitute(Globalization.getString("petSys.17"),this.localValue(param2)));
      }
      
      private function selectRadioHandler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         this.selectedReinforceTempID = param1.currentTarget.name;
      }
      
      public function setData(param1:PetData) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         if(param1)
         {
            this.qualityInfo.txt_lv.visible = true;
            this.qualityInfo.txt_quality.visible = true;
            this.txt_num.htmlText = StringUtil.substitute(Globalization.getString("petSys.5"),param1.getCostFoodNum());
            this.qualityInfo.txt_lv.text = param1.lv.toString();
            this.qualityInfo.txt_quality.text = StringUtil.substitute(Globalization.getString("infoMc.3"),param1.quality);
            this.qualityInfo.txt_quality.textColor = ItemQualityInfo.getQualityColor(param1.quality);
            _loc2_ = Boolean(param1.isFreshing());
            _loc3_ = Number(param1.getPetMaxQualityInfo());
            this.setBarValue(this.qualityInfo.pro_stren,this.qualityInfo.txt_stren,this.qualityInfo.txt_str_add,param1.pow_cur,_loc3_,param1.pow_add,_loc2_);
            _loc4_ = Number(param1.getPetMaxQualityInfo());
            this.setBarValue(this.qualityInfo.pro_agi,this.qualityInfo.txt_agi,this.qualityInfo.txt_agi_add,param1.sen_cur,_loc4_,param1.sen_add,_loc2_);
            _loc5_ = Number(param1.getPetMaxQualityInfo());
            this.setBarValue(this.qualityInfo.pro_body,this.qualityInfo.txt_body,this.qualityInfo.txt_body_add,param1.phy_cur,_loc5_,param1.phy_add,_loc2_);
            _loc6_ = Number(param1.getPetMaxQualityInfo());
            this.setBarValue(this.qualityInfo.pro_int,this.qualityInfo.txt_int,this.qualityInfo.txt_int_add,param1.int_cur,_loc6_,param1.int_add,_loc2_);
            param1.getCostFoodNum();
            this.btn_fresh.enabled = this.btn_fresh.visible = !param1.isFreshing();
            this.btn_save.enabled = this.btn_save.visible = this.btn_tihuan.enabled = this.btn_tihuan.visible = param1.isFreshing();
         }
         else
         {
            this.qualityInfo.txt_lv.visible = false;
            this.qualityInfo.txt_quality.visible = false;
            this.setBarValue(this.qualityInfo.pro_stren,this.qualityInfo.txt_stren,this.qualityInfo.txt_str_add,0,0,0,false);
            this.setBarValue(this.qualityInfo.pro_agi,this.qualityInfo.txt_agi,this.qualityInfo.txt_agi_add,0,0,0,false);
            this.setBarValue(this.qualityInfo.pro_body,this.qualityInfo.txt_body,this.qualityInfo.txt_body_add,0,0,0,false);
            this.setBarValue(this.qualityInfo.pro_int,this.qualityInfo.txt_int,this.qualityInfo.txt_int_add,0,0,0,false);
         }
      }
      
      private function setBarValue(param1:ProgressBar, param2:Label, param3:RichTextArea, param4:int, param5:int, param6:int, param7:Boolean) : void
      {
         var _loc8_:String = "";
         param1.updateProgressByVal(param4,param5);
         param2.htmlText = StringUtil.substitute(Globalization.getString("petSys.10"),ChineseString.numFloorToString(param4,100000),ChineseString.numFloorToString(param5,100000));
         if(param6 < 0)
         {
            _loc8_ = "<font color=\'#f13f53\'>" + param6 + "</font> :]";
         }
         else if(param6 > 0)
         {
            _loc8_ = "<font color=\'#44ff55\'>+" + param6 + "</font> :)";
         }
         else
         {
            _loc8_ = "";
         }
         param3.richText = _loc8_;
         param3.visible = param7;
      }
      
      private function localValue(param1:int) : String
      {
         return ChineseString.numFloorToString(param1,100000);
      }
   }
}

