package game.modules.groupwar.warinfo.view.components
{
   import com.greensock.TweenLite;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.modules.groupwar.utils.GL;
   import game.modules.groupwar.utils.TextureName;
   import game.modules.groupwar.warinfo.controller.ModelCommonCommand;
   import game.modules.groupwar.warinfo.controller.StartupCommand;
   import game.modules.groupwar.warinfo.model.DataProxy;
   import game.modules.groupwar.warinfo.model.ServiceProxy;
   import game.modules.groupwar.warinfo.model.vo.ClearingVO;
   import game.modules.groupwar.warinfo.model.vo.NoteVO;
   import game.modules.groupwar.warinfo.view.WarInfoMediator;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.CheckBox;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.TextStyle;
   import util.VectorUtilities;
   
   public class WarInfoComp extends UISprite
   {
      
      public static const AUTO_CHECK_BOX:String = "WarInfoCompAutoCheckBox";
      
      private var _facade:AppFacade;
      
      private var _resourceNum:Vector.<Label>;
      
      private var _report:ReportComp;
      
      private var _attackAndDefence:Vector.<UISprite>;
      
      private var _myHonorNum:Label;
      
      private var _myWinStreakNum:Label;
      
      private var _myGetResNum:Label;
      
      private var _myState:Vector.<UISprite>;
      
      private var _countdownLabel:Vector.<Label>;
      
      private var _inspireBTN:Vector.<ImgButton>;
      
      private var _userAttr:Vector.<UserAttrComp>;
      
      private var _auto:UISprite;
      
      private var _autoCheckBox:CheckBox;
      
      private var _top:TopComp;
      
      private var _sceneBTN:SceneBTNComp;
      
      private var _upInfo:UISprite;
      
      private var _ourBar:UISkin;
      
      private var _oppBar:UISkin;
      
      private var _barW:Number;
      
      private var _movePoint:UISkin;
      
      public function WarInfoComp(param1:int)
      {
         var _loc13_:int = 0;
         var _loc18_:Label = null;
         var _loc23_:Label = null;
         var _loc24_:ImgButton = null;
         var _loc25_:Label = null;
         super();
         var _loc2_:String = "swfs/PirateBattleField/PirateBattleFieldFireworks.swf";
         if(!Core.dataLib.chkData(_loc2_))
         {
            Core.dataLib.load([_loc2_]);
         }
         this._countdownLabel = new Vector.<Label>(5,true);
         this._resourceNum = new Vector.<Label>();
         this._upInfo = addChild(new UISprite()) as UISprite;
         var _loc3_:UISkin = this._upInfo.addChild(UIManager.getUISkin(TextureName.BLACK_BG)) as UISkin;
         _loc3_.setSize(338,130);
         var _loc4_:UISkin = this._upInfo.addChild(UIManager.getUISkin(TextureName.VS)) as UISkin;
         _loc4_.x = 136;
         _loc4_.y = 16;
         var _loc5_:UISkin = this._upInfo.addChild(UIManager.getUISkin(TextureName.OUR_ICON)) as UISkin;
         _loc5_.x = 96;
         var _loc6_:UISkin = this._upInfo.addChild(UIManager.getUISkin(TextureName.OPP_ICON)) as UISkin;
         _loc6_.x = 206;
         _loc5_.y = _loc6_.y = 36;
         var _loc7_:UISprite = this._upInfo.addChild(new UISprite()) as UISprite;
         _loc7_.x = 94;
         _loc7_.y = 64;
         var _loc8_:Label = _loc7_.addChild(new Label(Globalization.getString(GL.END_CD) + ":",TextFormatLib.format_0xFFB932_14px)) as Label;
         this._countdownLabel[0] = _loc7_.addChild(new Label("",TextFormatLib.format_0x00a8ff_14px)) as Label;
         this._countdownLabel[0].x = _loc8_.x + _loc8_.textWidth + 6;
         _loc8_.y = this._countdownLabel[0].y = 2;
         var _loc9_:UISprite = addChild(new UISprite()) as UISprite;
         _loc9_.y = 132;
         var _loc10_:UISkin = _loc9_.addChild(UIManager.getUISkin(TextureName.BG_V_1)) as UISkin;
         _loc10_.setSize(338,142);
         var _loc11_:int = 2;
         this._attackAndDefence = new Vector.<UISprite>(_loc11_,true);
         var _loc12_:Vector.<String> = VectorUtilities.getFixedString([TextureName.ATTACK_LV_ICON,TextureName.DEFENCE_LV_ICON]);
         _loc13_ = 0;
         while(_loc13_ < _loc11_)
         {
            this._attackAndDefence[_loc13_] = _loc9_.addChild(new UISprite()) as UISprite;
            this._attackAndDefence[_loc13_].x = 16 + _loc13_ * 77;
            this._attackAndDefence[_loc13_].y = 8;
            this._attackAndDefence[_loc13_].addChild(UIManager.getUISkin(_loc12_[_loc13_])) as UISkin;
            _loc25_ = this._attackAndDefence[_loc13_].addChild(new Label("",TextFormatLib.format_0x00FF00_12px)) as Label;
            _loc25_.x = 21;
            _loc25_.y = 1;
            _loc13_++;
         }
         var _loc14_:UISkin = _loc9_.addChild(UIManager.getUISkin(TextureName.SPLIT_HORIZONTAL)) as UISkin;
         _loc14_.x = 10;
         _loc14_.y = 30;
         _loc14_.setSize(150,2);
         this._inspireBTN = new Vector.<ImgButton>(2,true);
         this._userAttr = new Vector.<UserAttrComp>(2,true);
         var _loc15_:Vector.<String> = VectorUtilities.getFixedString([TextureName.BTN_EXP_INSPIRE,TextureName.BTN_GOLD_INSPIRE]);
         var _loc16_:Vector.<String> = VectorUtilities.getFixedString([TextureName.EXP_ICON,TextureName.GOLD_ICON]);
         var _loc17_:Vector.<String> = VectorUtilities.getFixedString([Globalization.getString(GL.EXPERIECE),Globalization.getString(GL.GOLD)]);
         _loc13_ = 0;
         while(_loc13_ < 2)
         {
            this._inspireBTN[_loc13_] = _loc9_.addChild(new ImgButton(UIManager.getMultiUISkin(_loc15_[_loc13_]))) as ImgButton;
            this._inspireBTN[_loc13_].x = 20 + _loc13_ * 68;
            this._inspireBTN[_loc13_].y = 38;
            this._inspireBTN[_loc13_].name = _loc15_[_loc13_];
            this._userAttr[_loc13_] = _loc9_.addChild(new UserAttrComp(_loc16_[_loc13_],_loc17_[_loc13_])) as UserAttrComp;
            this._userAttr[_loc13_].x = 186 + _loc13_ * 68;
            this._userAttr[_loc13_].y = 94;
            _loc13_++;
         }
         this._countdownLabel[4] = _loc9_.addChild(new Label("",TextFormatLib.format_0x00a8ff_14px)) as Label;
         this._countdownLabel[4].x = 20;
         this._countdownLabel[4].y = 92;
         _loc18_ = _loc9_.addChild(new Label(Globalization.getString(GL.MY_HONOR) + ":",TextFormatLib.format_0xFFB932_12px)) as Label;
         _loc18_.x = 186;
         this._myHonorNum = _loc9_.addChild(new Label("",TextFormatLib.format_0x00a8ff_12px)) as Label;
         this._myHonorNum.x = _loc18_.x + _loc18_.textWidth + 6;
         _loc18_.y = this._myHonorNum.y = 10;
         var _loc19_:Label = _loc9_.addChild(new Label(Globalization.getString(GL.MY_WIN_STREAK) + ":",TextFormatLib.format_0xFFB932_12px)) as Label;
         _loc19_.x = 186;
         this._myWinStreakNum = _loc9_.addChild(new Label("",TextFormatLib.format_0x00a8ff_12px)) as Label;
         this._myWinStreakNum.x = _loc19_.x + _loc19_.textWidth + 6;
         _loc19_.y = this._myWinStreakNum.y = 30;
         var _loc20_:Label = _loc9_.addChild(new Label(Globalization.getString(GL.PLUNDER_SCORE) + ":",TextFormatLib.format_0xFFB932_12px)) as Label;
         _loc20_.x = 186;
         this._myGetResNum = _loc9_.addChild(new Label("",TextFormatLib.format_0x00a8ff_12px)) as Label;
         this._myGetResNum.x = _loc20_.x + _loc20_.textWidth + 6;
         _loc20_.y = this._myGetResNum.y = 50;
         var _loc21_:int = 4;
         this._myState = new Vector.<UISprite>(_loc21_,true);
         var _loc22_:Vector.<String> = VectorUtilities.getFixedString([Globalization.getString(GL.CAN_JOIN),Globalization.getString(GL.FIGHTING),Globalization.getString(GL.JOIN_CD),Globalization.getString(GL.READY_JOIN_CD)]);
         _loc13_ = 0;
         while(_loc13_ < _loc21_)
         {
            this._myState[_loc13_] = _loc9_.addChild(new UISprite()) as UISprite;
            this._myState[_loc13_].x = 186;
            this._myState[_loc13_].y = 70;
            this._myState[_loc13_].visible = false;
            switch(_loc13_)
            {
               case 0:
                  this._myState[_loc13_].addChild(new Label(_loc22_[_loc13_],TextFormatLib.format_0x00FF00_12px)) as Label;
                  break;
               case 1:
                  this._myState[_loc13_].addChild(new Label(_loc22_[_loc13_],TextFormatLib.format_0xFFB932_12px)) as Label;
                  break;
               case 2:
                  _loc23_ = this._myState[_loc13_].addChild(new Label(_loc22_[_loc13_] + ":",TextFormatLib.format_0xFFB932_12px)) as Label;
                  this._countdownLabel[1] = this._myState[_loc13_].addChild(new Label("",TextFormatLib.format_0x00A8FF_12px)) as Label;
                  this._countdownLabel[1].x = _loc23_.textWidth + 6;
                  _loc24_ = this._myState[_loc13_].addChild(new ImgButton(UIManager.getMultiUISkin(TextureName.BTN_CD))) as ImgButton;
                  _loc24_.x = 108;
                  _loc24_.y = 2;
                  _loc24_.name = TextureName.BTN_CD;
                  break;
               case 3:
                  _loc23_ = this._myState[_loc13_].addChild(new Label(_loc22_[_loc13_] + ":",TextFormatLib.format_0xFFB932_12px)) as Label;
                  this._countdownLabel[3] = this._myState[_loc13_].addChild(new Label("",TextFormatLib.format_0x00A8FF_12px)) as Label;
                  this._countdownLabel[3].x = _loc23_.textWidth + 6;
            }
            _loc13_++;
         }
         this._auto = _loc9_.addChild(new UISprite()) as UISprite;
         this._auto.x = 186;
         this._auto.y = 116;
         this._auto.name = WarInfoComp.AUTO_CHECK_BOX;
         this._autoCheckBox = this._auto.addChild(new CheckBox(GL.AUTO,TextFormatLib.format_0xFFB932_12px,null,1)) as CheckBox;
         this._report = addChild(new ReportComp()) as ReportComp;
         this._top = addChild(new TopComp()) as TopComp;
         this._sceneBTN = addChild(new SceneBTNComp()) as SceneBTNComp;
         this.layout();
         this._initMVC(param1);
      }
      
      public function layout() : void
      {
         this._report.x = Core.stgW - this._report.width;
         this._top.x = Core.stgW - this._top.w;
         this._top.y = Core.stgH - this._top.height;
         this._sceneBTN.x = Core.stgW - this._sceneBTN.width - this._top.w - 10;
         this._sceneBTN.y = Core.stgH - this._sceneBTN.height - 10;
      }
      
      private function _initMVC(param1:int, param2:NoteVO = null) : void
      {
         this._facade = AppFacade.instance;
         this._initController();
         this._startup(param1,param2);
      }
      
      private function _initController() : void
      {
         this._facade.registerCommand(NoticeConst.GROUP_WAR_INFO_STARTUP,StartupCommand);
         this._facade.registerCommand(NoticeConst.GROUP_WAR_USER,ModelCommonCommand);
         this._facade.registerCommand(NoticeConst.GROUP_WAR_TOP,ModelCommonCommand);
         this._facade.registerCommand(NoticeConst.GROUP_WAR_ATTR,ModelCommonCommand);
         this._facade.registerCommand(NoticeConst.GROUP_WAR_INFO,ModelCommonCommand);
         this._facade.registerCommand(NoticeConst.GROUP_WAR_ENCOURAGE_CD,ModelCommonCommand);
         this._facade.registerCommand(NoticeConst.GROUP_WAR_RESOURCE,ModelCommonCommand);
         this._facade.registerCommand(NoticeConst.GROUP_WAR_REMOVE_JOIN_CD_OK,ModelCommonCommand);
         this._facade.registerCommand(NoticeConst.GROUP_WAR_MY_STATE,ModelCommonCommand);
         this._facade.registerCommand(NoticeConst.GROUP_WAR_ATTACK_DEFENCE,ModelCommonCommand);
         this._facade.registerCommand(NoticeConst.GROUP_WAR_REPORT,ModelCommonCommand);
         this._facade.registerCommand(NoticeConst.GROUP_WAR_CLEARING,ModelCommonCommand);
      }
      
      private function _startup(param1:int, param2:NoteVO = null) : void
      {
         this._facade.sendNotification(NoticeConst.GROUP_WAR_INFO_STARTUP,[this,param1,param2]);
      }
      
      public function createVS(param1:String, param2:String) : void
      {
         var _loc3_:UISprite = this._upInfo.addChild(new UISprite()) as UISprite;
         _loc3_.x = 8;
         _loc3_.y = 92;
         _loc3_.addChild(UIManager.getUISkin(TextureName.BAR_BG)) as UISkin;
         this._barW = 315;
         var _loc4_:UISprite = _loc3_.addChild(new UISprite()) as UISprite;
         _loc4_.x = 5;
         _loc4_.y = 4;
         this._ourBar = _loc4_.addChild(UIManager.getUISkin(param1)) as UISkin;
         this._oppBar = _loc4_.addChild(UIManager.getUISkin(param2)) as UISkin;
         this._ourBar.width = this._oppBar.width = this._barW;
         this._ourBar.height = this._ourBar.height = 7;
         this._movePoint = _loc4_.addChild(UIManager.getUISkin(TextureName.MOVE_POINT)) as UISkin;
         this._movePoint.y = -6;
      }
      
      public function changeVS(param1:int, param2:int, param3:int, param4:Object = null, param5:Boolean = false) : void
      {
         this._ourBar.width = param1 / param3 * this._barW;
         this._oppBar.width = param2 / param3 * this._barW;
         this._oppBar.x = this._barW - this._oppBar.width;
         this._movePoint.x = this._ourBar.width - (this._movePoint.width >> 1);
         if(param4)
         {
            if(param5)
            {
               TweenLite.to(this._ourBar,0.6,{"glowFilter":{
                  "color":param4,
                  "alpha":1,
                  "blurX":20,
                  "blurY":20,
                  "strength":2
               }});
               TweenLite.to(this._ourBar,0.6,{
                  "delay":0.6,
                  "glowFilter":{
                     "color":param4,
                     "alpha":1,
                     "blurX":0,
                     "blurY":0,
                     "strength":1
                  }
               });
            }
            else
            {
               TweenLite.to(this._oppBar,0.6,{"glowFilter":{
                  "color":param4,
                  "alpha":1,
                  "blurX":20,
                  "blurY":20,
                  "strength":2
               }});
               TweenLite.to(this._oppBar,0.6,{
                  "delay":0.6,
                  "glowFilter":{
                     "color":param4,
                     "alpha":1,
                     "blurX":0,
                     "blurY":0,
                     "strength":1
                  }
               });
            }
         }
      }
      
      private function _createWarLogo(param1:String, param2:String, param3:Point, param4:Point, param5:Sprite = null) : void
      {
         var _loc6_:UISprite = addChild(new UISprite()) as UISprite;
         if(param5)
         {
            param5.addChild(_loc6_);
         }
         var _loc7_:MovieClip = _loc6_.addChild(AssetManager.getMc(param1)) as MovieClip;
         _loc7_.x = param3.x;
         _loc7_.y = param3.y;
         var _loc8_:UISkin = _loc6_.addChild(UIManager.getUISkin(param2)) as UISkin;
         _loc8_.x = param4.x;
         _loc8_.y = param4.y;
         _loc6_.mouseEnabled = false;
         _loc6_.mouseChildren = false;
      }
      
      private function _createResource(param1:Sprite, param2:Point) : void
      {
         var _loc3_:Label = param1.addChild(new Label(Globalization.getString(GL.RESOURCE) + ":",TextFormatLib.format_0xFFB932_12px)) as Label;
         _loc3_.x = param2.x;
         var _loc4_:Label = param1.addChild(new Label("",TextFormatLib.format_0xFFED89_12px)) as Label;
         _loc4_.x = _loc3_.x + _loc3_.textWidth + 6;
         _loc3_.y = _loc4_.y = param2.y;
         this._resourceNum[this._resourceNum.length] = _loc4_;
      }
      
      public function createWarLogoResource(param1:Point, param2:String, param3:String, param4:Point, param5:Point, param6:Point) : void
      {
         var _loc7_:UISprite = this._upInfo.addChild(new UISprite()) as UISprite;
         _loc7_.x = param1.x;
         _loc7_.y = param1.y;
         this._createWarLogo(param2,param3,param4,param5,_loc7_);
         this._createResource(_loc7_,param6);
      }
      
      public function setResourceNum(param1:int, param2:String) : void
      {
         this._resourceNum[param1].text = "[" + param2 + "]";
      }
      
      public function setMyGetResNum(param1:String) : void
      {
         this._myGetResNum.text = "[" + param1 + "]";
      }
      
      public function setAttackAndDefence(param1:String = null, param2:int = 0) : void
      {
         var _loc3_:Label = this._attackAndDefence[param2].getChildAt(1) as Label;
         if(param1)
         {
            _loc3_.text = "+" + param1;
         }
         var _loc4_:String = GL.ATTACK_LV_ADD;
         if(param2)
         {
            _loc4_ = GL.DEFENCE_LV_ADD;
         }
         var _loc5_:String = StringUtil.substitute(Globalization.getString(_loc4_),_loc3_.text.replace("+",""));
         this._attackAndDefence[param2].setToolTip(_loc5_,UISprite.CENTER_MIDDLE);
      }
      
      public function setInspireTip(param1:int, param2:String) : void
      {
         this._inspireBTN[param1].setToolTip(param2);
      }
      
      public function setInspireEXPEnabled(param1:Boolean) : void
      {
         this._inspireBTN[0].enabled = param1;
      }
      
      public function setUserAttr(param1:int, param2:Number) : void
      {
         this._userAttr[param1].setAttrValue(param2);
      }
      
      public function addStartCD() : void
      {
         var _loc1_:UISprite = addChild(new UISprite()) as UISprite;
         var _loc2_:Label = _loc1_.addChild(new Label(Globalization.getString(GL.READY_CD) + ":",TextFormatLib.format_0xFFB932_22px_bold)) as Label;
         this._countdownLabel[2] = _loc1_.addChild(new Label("",TextFormatLib.format_0x00A8FF_22px_bold)) as Label;
         this._countdownLabel[2].x = _loc2_.x + _loc2_.textWidth + 6;
         _loc2_.y = this._countdownLabel[2].y = 2;
         _loc1_.x = (Core.stgW >> 1) - (_loc1_.width >> 1) - 50;
         _loc1_.y = (Core.stgH >> 1) - 20;
      }
      
      public function removeStartCD() : void
      {
         removeChild(this._countdownLabel[2].parent);
         this._countdownLabel[2] = null;
         this.playOnce(TextureName.FIGHT_START);
      }
      
      public function playOnce(param1:String, param2:Number = 0) : void
      {
         var duration:Number;
         var mc:MovieClip = null;
         var textureName:String = param1;
         var offsetY:Number = param2;
         mc = addChild(AssetManager.getMc(textureName)) as MovieClip;
         mc.x = Core.stgW >> 1;
         mc.y = (Core.stgH >> 1) + offsetY;
         mc.gotoAndStop(1);
         duration = mc.totalFrames / Core.stg.frameRate;
         TweenLite.from(mc,0.2,{"alpha":0});
         TweenLite.to(mc,duration,{
            "delay":0.2,
            "frame":mc.totalFrames
         });
         TweenLite.to(mc,0.2,{
            "delay":duration,
            "alpha":0,
            "onComplete":function():void
            {
               removeChild(mc);
            }
         });
      }
      
      public function freshenTime(param1:int, param2:Number, param3:Number = NaN, param4:Number = NaN, param5:Boolean = false, param6:String = "") : void
      {
         this._countdownLabel[param1].text = TextStyle.formatTime(param2,param3,param4,param5,param6);
      }
      
      public function setMyState(param1:int) : void
      {
         var _loc2_:* = 3;
         while(_loc2_ > -1)
         {
            if(_loc2_ == param1)
            {
               this._myState[_loc2_].visible = true;
            }
            else
            {
               this._myState[_loc2_].visible = false;
            }
            _loc2_--;
         }
         if(!this._autoCheckBox.isCheck)
         {
            this._sceneBTN.btnEnabled(Boolean(param1 != 1),0);
         }
         this._sceneBTN.btnEnabled(Boolean(param1 != 1),1);
      }
      
      public function setJoinCDBTNTip(param1:String) : void
      {
         (this._myState[2].getChildAt(2) as ImgButton).setToolTip(param1);
      }
      
      public function setAutoTip(param1:Boolean, param2:int) : void
      {
         if(!param1)
         {
            this._auto.mouseChildren = false;
         }
         if(param2 == 1)
         {
            this._auto.setToolTip(GL.AUTO_TYPE_1);
         }
         else if(param2 == 2)
         {
            this._auto.setToolTip(GL.AUTO_TYPE_2);
         }
      }
      
      public function setClearing(param1:ClearingVO) : void
      {
         var _loc2_:ClearingComp = null;
         var _loc3_:ClearingHalfComp = null;
         if(param1.roundEnd)
         {
            _loc2_ = addChild(new ClearingComp()) as ClearingComp;
            _loc2_.showBg(param1);
         }
         else
         {
            _loc3_ = addChild(new ClearingHalfComp()) as ClearingHalfComp;
            _loc3_.showBg(param1);
         }
         addChild(this._top);
      }
      
      public function kill() : void
      {
         this._facade.removeMultiCommand(NoticeConst.GROUP_WAR_INFO_STARTUP,NoticeConst.GROUP_WAR_USER,NoticeConst.GROUP_WAR_TOP,NoticeConst.GROUP_WAR_ATTR,NoticeConst.GROUP_WAR_INFO,NoticeConst.GROUP_WAR_ENCOURAGE_CD,NoticeConst.GROUP_WAR_RESOURCE,NoticeConst.GROUP_WAR_REMOVE_JOIN_CD_OK,NoticeConst.GROUP_WAR_MY_STATE,NoticeConst.GROUP_WAR_ATTACK_DEFENCE,NoticeConst.GROUP_WAR_REPORT,NoticeConst.GROUP_WAR_CLEARING);
         this._facade.removeProxy(ServiceProxy.NAME);
         this._facade.removeProxy(DataProxy.NAME);
         this._facade.removeMediator(WarInfoMediator.NAME);
         dispose();
      }
      
      public function get report() : ReportComp
      {
         return this._report;
      }
      
      public function get myHonorNum() : Label
      {
         return this._myHonorNum;
      }
      
      public function get countdownLabel() : Vector.<Label>
      {
         return this._countdownLabel;
      }
      
      public function get top() : TopComp
      {
         return this._top;
      }
      
      public function get myWinStreakNum() : Label
      {
         return this._myWinStreakNum;
      }
      
      public function get auto() : UISprite
      {
         return this._auto;
      }
      
      public function get autoCheckBox() : CheckBox
      {
         return this._autoCheckBox;
      }
      
      public function get sceneBTN() : SceneBTNComp
      {
         return this._sceneBTN;
      }
   }
}

