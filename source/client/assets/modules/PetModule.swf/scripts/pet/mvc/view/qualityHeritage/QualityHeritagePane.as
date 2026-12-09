package pet.mvc.view.qualityHeritage
{
   import flash.events.DataEvent;
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.data.pet.PetData;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.modules.PackPassWordLock.view.PackPassWordLockDataManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.rooms.RoomManager;
   import game.rooms.RoomsLib;
   import game.rooms.framework.templates.Template_PetRoom;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.ChineseString;
   import util.Globalization;
   
   public class QualityHeritagePane extends UISprite
   {
      
      public static const HERITAGE_ITEM:String = "heritage_item";
      
      public static const HERITAGE_GOLD:String = "heritage_gold";
      
      private var mc:QualityHeritageMC;
      
      private var _srcPet:PetData;
      
      private var _tarPet:PetData;
      
      private var change_pow:int;
      
      private var change_sen:int;
      
      private var change_phy:int;
      
      private var change_int:int;
      
      private var exp_lv:Array;
      
      private var grow_exp_lv:Array;
      
      private var _needGold:int;
      
      private var _needItemName:String;
      
      private var petDescWinName:String = "petDescWin";
      
      public function QualityHeritagePane()
      {
         super();
         this.mc = new QualityHeritageMC();
         addChild(this.mc);
         this.mc.radio_item.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
         this.mc.btn_heritage.addEventListener(MouseEvent.CLICK,this.clickHandler);
         this.mc.btn_HeritageDesc.addEventListener(MouseEvent.CLICK,this.openDescHandler);
      }
      
      private function openDescHandler(param1:MouseEvent) : void
      {
         var _loc2_:PopUpWindow = new PopUpWindow(440,262,UIManager.getUISkin("win_guide"),false);
         this.createDescPane(_loc2_.pane);
         PopUpCenter.addPopUp(this.petDescWinName,_loc2_,true,true);
      }
      
      private function createDescPane(param1:UISprite) : void
      {
         var _loc3_:Label = null;
         var _loc2_:UISkin = UIManager.getUISkin("pane_bg_light");
         _loc2_.setSize(424,185);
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
         var _loc4_:TextFormat = TextFormatLib.format_0xFFED89_12px;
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
         var _loc5_:Template_PetRoom = Template_PetRoom(RoomManager.instance.getRoomTemplate(RoomsLib.PET_ROOM));
         var _loc6_:int = _loc5_.heritage_expRate / 100;
         var _loc7_:int = _loc5_.heritage_growExpRate / 100;
         var _loc8_:String = StringUtil.substitute(Globalization.getString("petSys.95"),_loc6_,_loc7_);
         _loc8_ = _loc8_ + Globalization.getString("petSys.96");
         _loc8_ = _loc8_ + Globalization.getString("petSys.97");
         _loc3_.htmlText = _loc8_;
         var _loc9_:Button = new Button(Globalization.queding,null,70,UIManager.getMultiUISkin("button_big"));
         _loc9_.x = 182;
         _loc9_.y = 189;
         param1.addChild(_loc9_);
         _loc9_.addEventListener(MouseEvent.CLICK,this.doOk);
      }
      
      private function doOk(param1:MouseEvent) : void
      {
         param1.currentTarget.removeEventListener(MouseEvent.CLICK,this.doOk);
         PopUpCenter.removePopUp(this.petDescWinName);
      }
      
      private function clickHandler(param1:MouseEvent) : void
      {
         var hasExp:Boolean = false;
         var hasGrowExp:Boolean = false;
         var event:MouseEvent = param1;
         if(!PackPassWordLockDataManager.getInstance().popUpLockWindow())
         {
            if(Boolean(this._srcPet) && Boolean(this._tarPet))
            {
               if(this._srcPet.heritageNum <= 0)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":StringUtil.substitute(Globalization.getString("petSys.110"),this._srcPet.name),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               if(this._tarPet.beHeritageNum <= 0)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":StringUtil.substitute(Globalization.getString("petSys.111"),this._tarPet.name),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               hasExp = Boolean(this.exp_lv) && this.exp_lv[0] > 0;
               hasGrowExp = Boolean(this.grow_exp_lv) && this.grow_exp_lv[0] > 0;
               if(this.change_int <= 0 && this.change_sen <= 0 && this.change_pow <= 0 && this.change_phy <= 0 && !hasExp && !hasGrowExp)
               {
                  PopUpCenter.confirmWin(Globalization.getString("petSys.102"),function okHandler():*
                  {
                     if(mc.radio_gold.isCheck)
                     {
                        mc.dispatchEvent(new DataEvent(DataEvent.DATA,true,false,HERITAGE_GOLD));
                     }
                     else if(mc.radio_item.isCheck)
                     {
                        mc.dispatchEvent(new DataEvent(DataEvent.DATA,true,false,HERITAGE_ITEM));
                     }
                  },null,0,true);
                  return;
               }
               if(this.mc.radio_gold.isCheck)
               {
                  PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("petSys.115"),this._needGold),function okHandler():*
                  {
                     mc.dispatchEvent(new DataEvent(DataEvent.DATA,true,false,HERITAGE_GOLD));
                  },null,0,true);
               }
               else if(this.mc.radio_item.isCheck)
               {
                  PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("petSys.114"),this._needItemName),function okHandler():*
                  {
                     mc.dispatchEvent(new DataEvent(DataEvent.DATA,true,false,HERITAGE_ITEM));
                  },null,0,true);
               }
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
      
      public function setRadioData(param1:String, param2:int, param3:int, param4:int) : void
      {
         this.mc.radio_item.text = param1;
         this.mc.radio_item.setCost(StringUtil.substitute(Globalization.getString("petSys.79"),"  " + param1 + "  " + param3 + "/" + param2));
         this.mc.radio_gold.setCost(StringUtil.substitute(Globalization.getString("petSys.81"),param4));
         this._needGold = param4;
         this._needItemName = param1;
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
         var _loc13_:int = 0;
         var _loc14_:int = 0;
         var _loc15_:String = null;
         var _loc16_:String = null;
         var _loc17_:int = 0;
         var _loc18_:int = 0;
         var _loc19_:int = 0;
         var _loc20_:int = 0;
         var _loc21_:String = null;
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
            this.exp_lv = this._srcPet ? this._tarPet.getHeritageExpAndLv(this._srcPet.getAllExp()) : [0,0,0];
            this.grow_exp_lv = this._srcPet ? this._tarPet.getHeritageGrowExpAndGrowLv(this._srcPet.getAllGrowExp(),this._tarPet.lv + this.exp_lv[1]) : [0,0];
            _loc9_ = this.getShowInfo(this._tarPet.lv,this.exp_lv[1],true);
            _loc10_ = this.getShowInfo(this._tarPet.grow_up_lv,this.grow_exp_lv[1],true);
            this.change_pow = this._srcPet ? int(this._tarPet.getAfterHeritageAllValue(this._srcPet.pow_cur,this._tarPet.pow_cur) - this._tarPet.pow_cur) : 0;
            this.change_int = this._srcPet ? int(this._tarPet.getAfterHeritageAllValue(this._srcPet.int_cur,this._tarPet.int_cur) - this._tarPet.int_cur) : 0;
            _loc11_ = int(this._tarPet.getPetMaxQualityInfoByType(PetData.Q_POW,this.grow_exp_lv[1]));
            _loc12_ = int(this._tarPet.getPetMaxQualityInfoByType(PetData.Q_INT,this.grow_exp_lv[1]));
            _loc13_ = this._tarPet.pow_cur + this.change_pow - _loc11_;
            _loc14_ = this._tarPet.int_cur + this.change_int - _loc12_;
            _loc13_ = _loc13_ < 0 ? 0 : _loc13_;
            _loc14_ = _loc14_ < 0 ? 0 : _loc14_;
            _loc3_ = this.getShowInfo(this._tarPet.pow_cur,this.change_pow == 0 ? 0 : int(this.change_pow - _loc13_),true);
            _loc4_ = this.getShowInfo(this._tarPet.int_cur,this.change_int == 0 ? 0 : int(this.change_int - _loc14_),true);
            this.mc.txt_21.htmlText = StringUtil.substitute(Globalization.getString("petSys.106"),_loc9_) + "\n" + StringUtil.substitute(Globalization.getString("petSys.107"),_loc10_) + "\n" + StringUtil.substitute(Globalization.getString("petSys.71"),_loc3_) + "\n" + StringUtil.substitute(Globalization.getString("petSys.73"),_loc4_);
            _loc15_ = this.getShowInfo(this._tarPet.lv,this.exp_lv[0],true);
            _loc16_ = this.getShowInfo(this._tarPet.lv,this.grow_exp_lv[0],true);
            this.change_sen = this._srcPet ? int(this._tarPet.getAfterHeritageAllValue(this._srcPet.sen_cur,this._tarPet.sen_cur) - this._tarPet.sen_cur) : 0;
            this.change_phy = this._srcPet ? int(this._tarPet.getAfterHeritageAllValue(this._srcPet.phy_cur,this._tarPet.phy_cur) - this._tarPet.phy_cur) : 0;
            _loc17_ = int(this._tarPet.getPetMaxQualityInfoByType(PetData.Q_PHY,this.grow_exp_lv[1]));
            _loc18_ = int(this._tarPet.getPetMaxQualityInfoByType(PetData.Q_SEN,this.grow_exp_lv[1]));
            _loc19_ = this._tarPet.phy_cur + this.change_phy - _loc17_;
            _loc20_ = this._tarPet.sen_cur + this.change_sen - _loc18_;
            _loc19_ = _loc19_ < 0 ? 0 : _loc19_;
            _loc20_ = _loc20_ < 0 ? 0 : _loc20_;
            _loc7_ = this.getShowInfo(this._tarPet.sen_cur,this.change_sen == 0 ? 0 : int(this.change_sen - _loc20_),true);
            _loc8_ = this.getShowInfo(this._tarPet.phy_cur,this.change_phy == 0 ? 0 : int(this.change_phy - _loc19_),true);
            this.mc.txt_22.htmlText = StringUtil.substitute(Globalization.getString("petSys.108"),_loc15_) + "\n" + StringUtil.substitute(Globalization.getString("petSys.109"),_loc16_) + "\n" + StringUtil.substitute(Globalization.getString("petSys.72"),_loc7_) + "\n" + StringUtil.substitute(Globalization.getString("petSys.74"),_loc8_);
            this.mc.icon2.clear();
            this.mc.icon2.setData(UrlManager.getPetIconUrl(this._tarPet.icon));
            this.mc.notice_lbl2.visible = false;
         }
         if(Boolean(this._srcPet) && Boolean(this._tarPet))
         {
            _loc21_ = this.getQulityOverFlowNoticeInfo();
            if(this.exp_lv[2] > 0)
            {
               this.mc.txt_notice_exp.text = StringUtil.substitute(Globalization.getString("petSys.112"),this.localValue(this.exp_lv[2]));
               this.mc.txt_notice_aim_desc.y = 242;
               this.mc.txt_notice_aim.y = 242;
            }
            else
            {
               this.mc.txt_notice_exp.text = "";
               this.mc.txt_notice_aim_desc.y = 226;
               this.mc.txt_notice_aim.y = 226;
            }
            if(this.grow_exp_lv[1] == 0)
            {
               if(this.mc.txt_notice_exp.text != "")
               {
                  this.mc.txt_notice_exp.text += ",";
               }
               this.mc.txt_notice_exp.text += Globalization.getString("petSys.116");
               this.mc.txt_notice_aim.y = this.mc.txt_notice_aim_desc.y = 226 + this.mc.txt_notice_exp.textHeight + 2;
            }
            this.mc.txt_notice_aim.text = _loc21_ == "" ? "" : Globalization.getString("petSys.90");
            this.mc.txt_notice_aim_desc.text = _loc21_;
         }
         else
         {
            this.mc.txt_notice_aim.text = "";
            this.mc.txt_notice_aim_desc.text = "";
         }
      }
      
      private function getQulityOverFlowNoticeInfo() : String
      {
         var _loc1_:String = "";
         var _loc2_:int = this._tarPet.phy_cur + this.change_phy - this._tarPet.getPetMaxQualityInfoByType(PetData.Q_PHY,this.grow_exp_lv[1]);
         var _loc3_:int = this._tarPet.pow_cur + this.change_pow - this._tarPet.getPetMaxQualityInfoByType(PetData.Q_POW,this.grow_exp_lv[1]);
         var _loc4_:int = this._tarPet.sen_cur + this.change_sen - this._tarPet.getPetMaxQualityInfoByType(PetData.Q_SEN,this.grow_exp_lv[1]);
         var _loc5_:int = this._tarPet.int_cur + this.change_int - this._tarPet.getPetMaxQualityInfoByType(PetData.Q_INT,this.grow_exp_lv[1]);
         _loc1_ += _loc3_ > 0 ? StringUtil.substitute(Globalization.getString("petSys.91"),this.localValue(_loc3_)) + "," : "";
         _loc1_ += _loc4_ > 0 ? StringUtil.substitute(Globalization.getString("petSys.92"),this.localValue(_loc4_)) + "," : "";
         _loc1_ += _loc5_ > 0 ? StringUtil.substitute(Globalization.getString("petSys.93"),this.localValue(_loc5_)) + "," : "";
         _loc1_ += _loc2_ > 0 ? StringUtil.substitute(Globalization.getString("petSys.94"),this.localValue(_loc2_)) + "," : "";
         return _loc1_.replace(/,$/,"");
      }
      
      private function getShowInfo(param1:Number, param2:int, param3:Boolean) : String
      {
         var _loc4_:String = this.localValue(param1);
         var _loc5_:String = this.localValue(param2);
         if(_loc5_ == "0")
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

