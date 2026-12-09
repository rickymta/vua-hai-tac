package pet.mvc.view.qualityHeritage
{
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.data.pet.PetData;
   import game.items.ItemManager;
   import game.items.framework.interfaces.IBasicInterface;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.modules.PackPassWordLock.view.PackPassWordLockDataManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import pet.mvc.mediator.PetQualityMediator;
   import util.ChineseString;
   import util.Globalization;
   
   public class HighQualityHeritagePane extends UISprite
   {
      
      private var mc:HighQualityHeritageMC;
      
      private var _srcPet:PetData;
      
      private var _tarPet:PetData;
      
      private var hasItemNum:int;
      
      private var exp_lv:Array;
      
      private var grow_exp_lv:Array;
      
      private var change_pow:int;
      
      private var change_sen:int;
      
      private var change_phy:int;
      
      private var change_int:int;
      
      private var out_pow:int;
      
      private var out_int:int;
      
      private var out_phy:int;
      
      private var out_sen:int;
      
      private var highPetDescWinName:String = "highPetDescWin";
      
      public function HighQualityHeritagePane()
      {
         super();
         this.mc = new HighQualityHeritageMC();
         addChild(this.mc);
         this.mc.btn_heritage.addEventListener(MouseEvent.CLICK,this.clickHandler);
         this.mc.btn_HeritageDesc.addEventListener(MouseEvent.CLICK,this.openDescHandler);
      }
      
      public function openDescHandler(param1:MouseEvent) : void
      {
         var _loc2_:PopUpWindow = new PopUpWindow(440,302,UIManager.getUISkin("win_guide"),false);
         this.createDescPane(_loc2_.pane);
         PopUpCenter.addPopUp(this.highPetDescWinName,_loc2_,true,true);
      }
      
      private function createDescPane(param1:UISprite) : void
      {
         var _loc3_:Label = null;
         var _loc2_:UISkin = UIManager.getUISkin("pane_bg_light");
         _loc2_.setSize(424,225);
         _loc2_.x = 4;
         param1.addChild(_loc2_);
         _loc2_ = UIManager.getUISkin("split_line2");
         _loc2_.width = 404;
         _loc2_.x = 14;
         _loc2_.y = 30;
         param1.addChild(_loc2_);
         _loc3_ = new Label(Globalization.getString("Strengthen.73"),TextFormatLib.format_0x00FF00_14px,[FilterLib.glow_0x272727]);
         _loc3_.autoSize = "center";
         _loc3_.x = 8;
         _loc3_.y = 8;
         _loc3_.width = 424;
         param1.addChild(_loc3_);
         var _loc4_:TextFormat = new TextFormat("Verdana",12,16772489);
         _loc4_.leading = 10;
         _loc3_ = new Label("",_loc4_,[FilterLib.glow_0x272727]);
         _loc4_.leading = 0;
         _loc3_.x = 12;
         _loc3_.y = 40;
         _loc3_.multiline = true;
         _loc3_.wordWrap = true;
         _loc3_.width = 415;
         _loc3_.mouseWheelEnabled = false;
         param1.addChild(_loc3_);
         _loc3_.htmlText = Globalization.getString("petSys.133");
         var _loc5_:Button = new Button(Globalization.queding,null,70,UIManager.getMultiUISkin("button_big"));
         _loc5_.x = 182;
         _loc5_.y = 230;
         param1.addChild(_loc5_);
         _loc5_.addEventListener(MouseEvent.CLICK,this.doOk);
      }
      
      private function doOk(param1:MouseEvent) : void
      {
         param1.currentTarget.removeEventListener(MouseEvent.CLICK,this.doOk);
         PopUpCenter.removePopUp(this.highPetDescWinName);
      }
      
      private function clickHandler(param1:MouseEvent) : void
      {
         var item:IBasicInterface = null;
         var event:MouseEvent = param1;
         if(!PackPassWordLockDataManager.getInstance().popUpLockWindow())
         {
            item = ItemManager.getInstance().getItemTemplate(PetQualityMediator.ITEMID.toString());
            if(Boolean(this._srcPet) && Boolean(this._tarPet))
            {
               if(this.hasItemNum <= 0)
               {
                  item = ItemManager.getInstance().getItemTemplate(PetQualityMediator.ITEMID.toString());
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":StringUtil.substitute(Globalization.getString("petSys.85"),item.name),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               if(this._srcPet.id == this._tarPet.id)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("petSys.84"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               if(this._srcPet.quality > this._tarPet.quality)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("petSys.134"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               if((this.change_pow - this.out_pow == 0 || this.change_pow - this.out_pow < 0) && (this.change_int - this.out_int == 0 || this.change_int - this.out_int < 0) && (this.change_phy - this.out_phy == 0 || this.change_phy - this.out_phy < 0) && (this.change_sen - this.out_sen == 0 || this.change_sen - this.out_sen < 0) && this._srcPet.getNatural_skill().lv <= this._tarPet.getNatural_skill().lv)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("petSys.135"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("petSys.138"),item.name),function():void
               {
                  AppFacade.instance.sendNotification(NoticeConst.CS_HIGHQUALITYPET,[_srcPet.id,_tarPet.id]);
               },null);
            }
            else
            {
               if(!this._srcPet)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("deputyPet.72"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               if(!this._tarPet)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("deputyPet.73"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
            }
         }
      }
      
      public function setSrcData(param1:PetData) : void
      {
         this._srcPet = param1;
         this.updateInfo();
      }
      
      public function setTarData(param1:PetData) : void
      {
         this._tarPet = param1;
         this.updateInfo();
      }
      
      private function updateInfo() : void
      {
         var _loc1_:String = null;
         var _loc2_:String = null;
         var _loc3_:String = null;
         var _loc4_:String = null;
         var _loc5_:String = null;
         var _loc6_:String = null;
         var _loc7_:String = null;
         var _loc8_:String = null;
         var _loc9_:String = null;
         var _loc10_:String = null;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         var _loc13_:String = null;
         var _loc14_:String = null;
         var _loc15_:int = 0;
         var _loc16_:int = 0;
         if(this._srcPet)
         {
            _loc1_ = this.getShowInfo(this._srcPet.lv,0,false);
            _loc2_ = this.getShowInfo(this._srcPet.grow_up_lv,0,false);
            _loc3_ = this.getShowInfo(this._srcPet.pow_cur,0,false);
            _loc4_ = this.getShowInfo(this._srcPet.int_cur,0,false);
            this.mc.txt_11.htmlText = StringUtil.substitute(Globalization.getString("petSys.106"),_loc1_) + "\n" + StringUtil.substitute(Globalization.getString("petSys.107"),_loc2_) + "\n" + StringUtil.substitute(Globalization.getString("petSys.71"),_loc3_) + "\n" + StringUtil.substitute(Globalization.getString("petSys.73"),_loc4_);
            _loc5_ = this.getShowInfo(this._srcPet.getAllExp(),0,false);
            _loc6_ = this.getShowInfo(this._srcPet.getAllGrowExp(),0,false);
            _loc7_ = this.getShowInfo(this._srcPet.sen_cur,0,false);
            _loc8_ = this.getShowInfo(this._srcPet.phy_cur,0,false);
            this.mc.txt_12.htmlText = StringUtil.substitute(Globalization.getString("petSys.108"),_loc5_) + "\n" + StringUtil.substitute(Globalization.getString("petSys.109"),_loc6_) + "\n" + StringUtil.substitute(Globalization.getString("petSys.72"),_loc7_) + "\n" + StringUtil.substitute(Globalization.getString("petSys.74"),_loc8_);
            this.mc.icon1.clear();
            this.mc.icon1.setData(UrlManager.getPetIconUrl(this._srcPet.icon));
            this.mc.notice_lbl1.visible = false;
         }
         if(this._tarPet)
         {
            this.exp_lv = this._srcPet ? this._tarPet.getHighHeritageExpAndLv(this._srcPet.getAllExp()) : [0,0,0];
            this.grow_exp_lv = this._srcPet ? this._tarPet.getHighHeritageGrowExpAndGrowLv(this._srcPet.getAllGrowExp(),this._tarPet.lv + this.exp_lv[1]) : [0,0];
            _loc9_ = this.getShowInfo(this._tarPet.lv,this.exp_lv[1],true);
            _loc10_ = this.getShowInfo(this._tarPet.grow_up_lv,this.grow_exp_lv[1],true);
            this.change_pow = this._srcPet ? int(this._tarPet.getAfterHighHeritageAllValue(this._srcPet.pow_cur,this._tarPet.pow_cur) - this._tarPet.pow_cur) : 0;
            this.change_int = this._srcPet ? int(this._tarPet.getAfterHighHeritageAllValue(this._srcPet.int_cur,this._tarPet.int_cur) - this._tarPet.int_cur) : 0;
            _loc11_ = int(this._tarPet.getPetMaxQualityInfoByType(PetData.Q_POW,this.grow_exp_lv[1]));
            _loc12_ = int(this._tarPet.getPetMaxQualityInfoByType(PetData.Q_INT,this.grow_exp_lv[1]));
            this.out_pow = this._tarPet.pow_cur + this.change_pow - _loc11_;
            this.out_int = this._tarPet.int_cur + this.change_int - _loc12_;
            this.out_pow = this.out_pow < 0 ? 0 : this.out_pow;
            this.out_int = this.out_int < 0 ? 0 : this.out_int;
            _loc3_ = this.getShowInfo(this._tarPet.pow_cur,this.change_pow == 0 ? 0 : int(this.change_pow - this.out_pow),true);
            _loc4_ = this.getShowInfo(this._tarPet.int_cur,this.change_int == 0 ? 0 : int(this.change_int - this.out_int),true);
            this.mc.txt_21.htmlText = StringUtil.substitute(Globalization.getString("petSys.106"),_loc9_) + "\n" + StringUtil.substitute(Globalization.getString("petSys.107"),_loc10_) + "\n" + StringUtil.substitute(Globalization.getString("petSys.71"),_loc3_) + "\n" + StringUtil.substitute(Globalization.getString("petSys.73"),_loc4_);
            _loc13_ = this.getShowInfo(this._tarPet.lv,this.exp_lv[0],true);
            _loc14_ = this.getShowInfo(this._tarPet.lv,this.grow_exp_lv[0],true);
            this.change_sen = this._srcPet ? int(this._tarPet.getAfterHighHeritageAllValue(this._srcPet.sen_cur,this._tarPet.sen_cur) - this._tarPet.sen_cur) : 0;
            this.change_phy = this._srcPet ? int(this._tarPet.getAfterHighHeritageAllValue(this._srcPet.phy_cur,this._tarPet.phy_cur) - this._tarPet.phy_cur) : 0;
            _loc15_ = int(this._tarPet.getPetMaxQualityInfoByType(PetData.Q_PHY,this.grow_exp_lv[1]));
            _loc16_ = int(this._tarPet.getPetMaxQualityInfoByType(PetData.Q_SEN,this.grow_exp_lv[1]));
            this.out_phy = this._tarPet.phy_cur + this.change_phy - _loc15_;
            this.out_sen = this._tarPet.sen_cur + this.change_sen - _loc16_;
            this.out_phy = this.out_phy < 0 ? 0 : this.out_phy;
            this.out_sen = this.out_sen < 0 ? 0 : this.out_sen;
            _loc7_ = this.getShowInfo(this._tarPet.sen_cur,this.change_sen == 0 ? 0 : int(this.change_sen - this.out_sen),true);
            _loc8_ = this.getShowInfo(this._tarPet.phy_cur,this.change_phy == 0 ? 0 : int(this.change_phy - this.out_phy),true);
            this.mc.txt_22.htmlText = StringUtil.substitute(Globalization.getString("petSys.108"),_loc13_) + "\n" + StringUtil.substitute(Globalization.getString("petSys.109"),_loc14_) + "\n" + StringUtil.substitute(Globalization.getString("petSys.72"),_loc7_) + "\n" + StringUtil.substitute(Globalization.getString("petSys.74"),_loc8_);
            this.mc.icon2.clear();
            this.mc.icon2.setData(UrlManager.getPetIconUrl(this._tarPet.icon));
            this.mc.notice_lbl2.visible = false;
         }
      }
      
      public function setRadioData(param1:String, param2:int) : void
      {
         this.mc.itemTxt.text = param1 + ":";
         this.mc.textItemNum.text = param2 + "/1";
         this.hasItemNum = param2;
      }
      
      private function getShowInfo(param1:Number, param2:int, param3:Boolean) : String
      {
         var _loc4_:String = this.localValue(param1);
         var _loc5_:String = this.localValue(param2);
         if(_loc5_ == "0" || param2 < 0)
         {
            return param3 ? Globalization.getString("petSys.98") : _loc4_;
         }
         if(param3)
         {
            return "<font color=\'#00ff00\'>+" + _loc5_ + "↑</font>";
         }
         return _loc4_;
      }
      
      private function localValue(param1:int) : String
      {
         return ChineseString.numFloorToString(param1,100000);
      }
   }
}

