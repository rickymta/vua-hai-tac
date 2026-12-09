package choiceness.mvc.view
{
   import choiceness.mvc.proxy.PeakFightState;
   import choiceness.mvc.proxy.ServiceChallengeProxy;
   import choiceness.mvc.proxy.UserFightInfo;
   import flash.events.DataEvent;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   import game.data.MainData;
   import game.events.BaseEvent;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mx.resources.ResourceManager;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.createLabel;
   
   public class CheerUsersWin extends PopUpWindow
   {
      
      public static const NAME:String = "choiceness.mvc.view.CheerUsersWin";
      
      public var btn_cheer:Button;
      
      private var icon1:IconSprite;
      
      private var icon2:IconSprite;
      
      private var cheeredSkin:UISkin;
      
      private var txt_notice:Label;
      
      private var _leftBellyTF:Label;
      
      private var _rightBellyTF:Label;
      
      private var _tf_Count:Label;
      
      private var _tf_needBelly:Label;
      
      private var _tf_count_L:Label;
      
      private var _tf_needBelly_L:Label;
      
      public function CheerUsersWin()
      {
         super(314,480);
         setTitleImageData(AssetManager.getImgData("serviceWar_cheerTitle"));
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.setSize(292,192);
         _loc1_.x = 6;
         pane.addChild(_loc1_);
         this.icon1 = new IconSprite("cheerUser");
         this.icon1.x = 20;
         this.icon1.y = 12;
         pane.addChild(this.icon1);
         _loc1_ = UIManager.getUISkin("serviceWar_VS");
         _loc1_.x = 130;
         _loc1_.y = 32;
         pane.addChild(_loc1_);
         this.icon2 = new IconSprite("cheerUser");
         this.icon2.x = 178;
         this.icon2.y = 12;
         pane.addChild(this.icon2);
         this.icon1.radio.addEventListener(MouseEvent.CLICK,this.onRadioClickHandler);
         this.icon2.radio.addEventListener(MouseEvent.CLICK,this.onRadioClickHandler);
         _loc1_ = UIManager.getUISkin("text_bg_2");
         _loc1_.setSize(286,68);
         _loc1_.x = 6;
         _loc1_.y = 227 + 64;
         pane.addChild(_loc1_);
         this._leftBellyTF = createLabel(Globalization.getString("peakFightRank.18"),10,240,200,pane,"left",TextFormatLib.format_0x00FF00_12px);
         this._rightBellyTF = createLabel(Globalization.getString("peakFightRank.18"),165,240,200,pane,"left",TextFormatLib.format_0x00FF00_12px);
         this._tf_count_L = createLabel(Globalization.getString("peakFightRank.19"),80,318,236,pane,"left",TextFormatLib.format_0xFFB932_12px);
         this._tf_needBelly_L = createLabel(Globalization.getString("peakFightRank.20"),80,334,236,pane,"left",TextFormatLib.format_0xFFB932_12px);
         this._tf_Count = createLabel("",186,318,236,pane,"left",TextFormatLib.format_0xFFB932_12px);
         this._tf_needBelly = createLabel("",162,334,236,pane,"left",TextFormatLib.format_0xFFB932_12px);
         createLabel(Globalization.getString("peakFightRank.21"),31,397,236,pane,"left",TextFormatLib.format_0xFFB932_12px);
         createLabel(Globalization.getString("peakFightRank.22"),60,416,236,pane,"left",TextFormatLib.format_0xFFB932_12px);
         this.txt_notice = createLabel("",34,296,236,pane,"center",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727],false,false);
         this.txt_notice.text = ResourceManager.getInstance().getString("Globalization","ServiceChallenge.83");
         this.txt_notice.visible = false;
         this.btn_cheer = new Button(ResourceManager.getInstance().getString("Globalization","ServiceChallenge.13"),TextFormatLib.format_0xFFB932_12px,60,UIManager.getMultiUISkin("button_big"));
         this.btn_cheer.x = 120;
         this.btn_cheer.y = 302 + 64;
         pane.addChild(this.btn_cheer);
         this.btn_cheer.addEventListener(MouseEvent.CLICK,this.cheerHandler);
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
         this.x = 611;
         this.y = 125;
      }
      
      protected function onRadioClickHandler(param1:MouseEvent) : void
      {
         if(this.icon1.radio.isCheck)
         {
            this._leftBellyTF.filters = [];
            this._rightBellyTF.filters = [FilterLib.enbaleFilter];
         }
         else
         {
            this._leftBellyTF.filters = [FilterLib.enbaleFilter];
            this._rightBellyTF.filters = [];
         }
      }
      
      private function cheerHandler(param1:MouseEvent) : void
      {
         if(!this.icon1.radio.isCheck && !this.icon2.radio.isCheck)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":ResourceManager.getInstance().getString("Globalization","ServiceChallenge.14"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         var _loc2_:IconSprite = this.icon1.radio.isCheck ? this.icon1 : this.icon2;
         var _loc3_:int = this.icon1.radio.isCheck ? 1 : 2;
         dispatchEvent(new BaseEvent(DataEvent.DATA,{
            "uid":_loc2_.id,
            "server_id":_loc2_.server_id,
            "selectID":_loc3_
         }));
      }
      
      public function setData(param1:Array, param2:UserFightInfo, param3:UserFightInfo, param4:int, param5:int, param6:int, param7:int, param8:Boolean) : void
      {
         var _loc20_:int = 0;
         var _loc9_:int = param2.pid == int(param1[0][1]) ? int(param1[0][0]) : int(param1[1][0]);
         var _loc10_:int = param3.pid == int(param1[0][1]) ? int(param1[0][0]) : int(param1[1][0]);
         this.icon1.setData(param2,param6,_loc9_);
         this.icon2.setData(param3,param6,_loc10_);
         var _loc11_:ServiceChallengeProxy = AppFacade.instance.retrieveProxy(ServiceChallengeProxy.NAME) as ServiceChallengeProxy;
         var _loc12_:Object = _loc11_.getUserInfoData();
         var _loc13_:Object = _loc11_.getMyCheerInfoData();
         var _loc14_:int = _loc11_.getCheerNeedBelly();
         var _loc15_:int = _loc9_ > 0 ? int(_loc10_ * _loc14_ / _loc9_) : 0;
         var _loc16_:int = _loc10_ > 0 ? int(_loc9_ * _loc14_ / _loc10_) : 0;
         var _loc17_:int = _loc11_.getCheerWinTimes();
         this._leftBellyTF.text = StringUtil.substitute(Globalization.getString("peakFightRank.18"),_loc14_ * _loc17_ + _loc15_);
         this._rightBellyTF.text = StringUtil.substitute(Globalization.getString("peakFightRank.18"),_loc14_ * _loc17_ + _loc16_);
         var _loc18_:int = int(_loc12_.rest_cheer_num);
         this._tf_needBelly.text = _loc14_.toString();
         this._tf_Count.text = _loc18_.toString();
         var _loc19_:Dictionary = this.getCheerInfo(_loc13_);
         if(_loc12_.is_promotion != 0)
         {
            this.setCheeredInfo(param2.uid,param3.uid,param5);
            this.btn_cheer.text = ResourceManager.getInstance().getString("Globalization","ServiceChallenge.16");
            this.btn_cheer.enabled = false;
            this.txt_notice.visible = true;
            this.txt_notice.text = Globalization.getString("peakFightRank.23");
            this.txt_notice.y = 318;
            this._tf_Count.visible = this._tf_count_L.visible = false;
            this._tf_needBelly_L.visible = this._tf_needBelly.visible = false;
            return;
         }
         if(_loc18_ <= 0)
         {
            this.setCheeredInfo(param2.uid,param3.uid,param5);
            this.btn_cheer.text = ResourceManager.getInstance().getString("Globalization","ServiceChallenge.16");
            this.btn_cheer.enabled = false;
            this.txt_notice.visible = true;
            this.txt_notice.text = Globalization.getString("peakFightRank.24");
            return;
         }
         if(!param8)
         {
            this.btn_cheer.text = ResourceManager.getInstance().getString("Globalization","ServiceChallenge.16");
            this.btn_cheer.enabled = false;
            this.txt_notice.visible = true;
            return;
         }
         this.txt_notice.visible = false;
         _loc20_ = int(MainData.getInstance().groupData.roleModle.level);
         this.setCheeredInfo(param2.uid,param3.uid,param5);
      }
      
      private function getCheerInfo(param1:Object) : Dictionary
      {
         var _loc3_:Object = null;
         var _loc2_:Dictionary = new Dictionary();
         for each(_loc3_ in param1)
         {
            _loc2_[_loc3_.stage + "_" + _loc3_.uid] = _loc3_;
         }
         return _loc2_;
      }
      
      public function updateCheerInfo(param1:int) : void
      {
         this.refreshCheerInfo(this.icon1.id,this.icon2.id,param1);
      }
      
      private function refreshCheerInfo(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:ServiceChallengeProxy = AppFacade.instance.retrieveProxy(ServiceChallengeProxy.NAME) as ServiceChallengeProxy;
         var _loc5_:Object = _loc4_.getMyCheerInfoData();
         var _loc6_:Dictionary = this.getCheerInfo(_loc5_);
         var _loc7_:int = PeakFightState.getCurrState(MainData.getInstance().peakFightData.id);
         this.cheeredSkin && this.cheeredSkin.parent && this.cheeredSkin.parent.removeChild(this.cheeredSkin);
         if(param1 == param3 || param2 == param3)
         {
            this.cheeredSkin = this.cheeredSkin || UIManager.getUISkin("serviceWar_bjCheered");
            this.cheeredSkin.x = param1 == param3 ? Number(this.icon1.x) : Number(this.icon2.x);
            this.cheeredSkin.y = this.icon1.y - 16;
            pane.addChild(this.cheeredSkin);
            this.btn_cheer.text = ResourceManager.getInstance().getString("Globalization","ServiceChallenge.17");
            this.btn_cheer.enabled = false;
            this.txt_notice.visible = true;
            if(param1 == param3)
            {
               this.icon1.radio.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
            }
            else
            {
               this.icon2.radio.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
            }
         }
      }
      
      private function setCheeredInfo(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:ServiceChallengeProxy = AppFacade.instance.retrieveProxy(ServiceChallengeProxy.NAME) as ServiceChallengeProxy;
         var _loc5_:Object = _loc4_.getMyCheerInfoData();
         var _loc6_:Dictionary = this.getCheerInfo(_loc5_);
         var _loc7_:int = PeakFightState.getCurrState(MainData.getInstance().peakFightData.id);
         this.cheeredSkin && this.cheeredSkin.parent && this.cheeredSkin.parent.removeChild(this.cheeredSkin);
         this.txt_notice.text = ResourceManager.getInstance().getString("Globalization","ServiceChallenge.14");
         this.txt_notice.visible = true;
         if(_loc6_[_loc7_ + "_" + param1] != null || _loc6_[_loc7_ + "_" + param2] != null)
         {
            this.cheeredSkin = this.cheeredSkin || UIManager.getUISkin("serviceWar_bjCheered");
            this.cheeredSkin.x = _loc6_[_loc7_ + "_" + param1] != null ? Number(this.icon1.x) : Number(this.icon2.x);
            this.cheeredSkin.y = this.icon1.y - 16;
            pane.addChild(this.cheeredSkin);
            this.btn_cheer.text = ResourceManager.getInstance().getString("Globalization","ServiceChallenge.17");
            this.btn_cheer.enabled = false;
            this.txt_notice.visible = true;
            this.txt_notice.text = ResourceManager.getInstance().getString("Globalization","ServiceChallenge.17");
            if(_loc6_[_loc7_ + "_" + param1] != null)
            {
               this.icon1.radio.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
            }
            else
            {
               this.icon2.radio.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
            }
         }
      }
   }
}

import choiceness.mvc.proxy.UserFightInfo;
import flash.display.Sprite;
import game.data.group.HeroDataUtil;
import game.manager.UIManager;
import game.manager.UrlManager;
import mmo.ext.font.TextFormatLib;
import mmo.ui.container.Icon;
import mmo.ui.control.UISkin;
import mmo.ui.control.button.RadioButton;
import mmo.ui.control.label.Label;
import util.Globalization;
import util.createLabel;

class IconSprite extends Sprite
{
   
   public var icon1:Icon;
   
   public var txt_name:Label;
   
   public var txt_lv:Label;
   
   public var txt_fight:Label;
   
   public var txt_cheerNum:Label;
   
   public var radio:RadioButton;
   
   public var id:int;
   
   public var server_id:int;
   
   public function IconSprite(param1:String)
   {
      super();
      var _loc2_:UISkin = UIManager.getUISkin("icon_bg");
      _loc2_.x = 19;
      addChild(_loc2_);
      _loc2_ = UIManager.getUISkin("train_bg");
      _loc2_.setSize(106,175);
      _loc2_.y = -7;
      addChild(_loc2_);
      this.icon1 = new Icon();
      this.icon1.x = 19;
      addChild(this.icon1);
      this.txt_name = createLabel("",0,88 - 15,106,this,"center");
      createLabel(Globalization.getString("ServiceChallenge.23"),8,110 - 15,0,this);
      this.txt_lv = createLabel("",45,110 - 15,0,this);
      createLabel(Globalization.getString("ServiceChallenge.24"),8,134 - 15,0,this);
      this.txt_fight = createLabel("",45,134 - 15,0,this);
      createLabel(Globalization.getString("peakFightRank.17"),8,134 - 15 + 24,0,this);
      this.txt_cheerNum = createLabel("",64,134 - 15 + 24,0,this);
      _loc2_ = UIManager.getUISkin("text_bg_11");
      _loc2_.setSize(56,22);
      _loc2_.x = 40;
      _loc2_.y = 187;
      addChild(_loc2_);
      this.radio = new RadioButton(Globalization.getString("challenge.33"),TextFormatLib.format_0xFFB932_12px,param1,false,UIManager.getMultiUISkin("btn_radio2"));
      this.radio.x = 12;
      this.radio.y = 188;
      this.radio.gap = 24;
      addChild(this.radio);
   }
   
   public function setData(param1:UserFightInfo, param2:int, param3:int) : void
   {
      this.icon1.setData(UrlManager.getHeroUrl(HeroDataUtil.indexHeroBigHeadImgBytid(param1.htid)));
      this.txt_name.text = param1.uname;
      this.txt_lv.text = param1.level.toString();
      this.txt_fight.text = param1.fightForce[param1.final_rank] ? String(param1.fightForce[param1.final_rank]) : Globalization.getString("challenge.14");
      this.id = param1.uid;
      this.server_id = param1.server_id;
      this.txt_cheerNum.text = param3.toString();
   }
   
   public function setCheerNum() : void
   {
   }
}
