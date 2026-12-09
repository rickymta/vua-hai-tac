package choiceness.mvc.view
{
   import choiceness.mvc.proxy.PeakFightState;
   import choiceness.mvc.proxy.ServiceChallengeProxy;
   import choiceness.mvc.proxy.UserFightInfo;
   import choiceness.mvc.view.ui.ButtonLine;
   import choiceness.mvc.view.ui.ChampionSprite;
   import choiceness.mvc.view.ui.HallOfLine;
   import choiceness.mvc.view.ui.Line;
   import choiceness.mvc.view.ui.LineSprite;
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   import game.data.MainData;
   import game.data.serviceChallenge.ServiceChallengeState;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mx.resources.ResourceManager;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.createLabel;
   import util.time.TimeManager;
   
   public class ServiceChallengeBattleInfo extends UISprite
   {
      
      public var ui32Box:UIBox;
      
      public var ui16Box:UIBox;
      
      public var ui8Box:UIBox;
      
      public var ui4Box:UIBox;
      
      private var box_32:Array;
      
      private var box_16:Array;
      
      private var box_8:Array;
      
      private var box_4:Array;
      
      private var box_2:Array;
      
      private var champSP:ChampionSprite;
      
      public var txt_state:Label;
      
      private var btn_flower:ImgButton;
      
      private var _curArea:int;
      
      public function ServiceChallengeBattleInfo()
      {
         super();
         this.champSP = new ChampionSprite();
         this.champSP.x = 356;
         this.champSP.y = 175;
         addChild(this.champSP);
         this.champSP.mouseChildren = this.champSP.mouseEnabled = false;
         this.txt_state = createLabel("",223,125,372,this,"center",TextFormatLib.format_0xffb932_14px_verdana,[FilterLib.glow_0x272727]);
         this.txt_state.visible = false;
         this.btn_flower = new ImgButton(UIManager.getMultiUISkin("btnThrowFlower"));
         this.btn_flower.x = 395;
         this.btn_flower.y = 320;
         this.btn_flower.visible = false;
         addChild(this.btn_flower);
         this.btn_flower.addEventListener(MouseEvent.CLICK,this.cheerChampHandler);
      }
      
      protected function cheerChampHandler(param1:MouseEvent) : void
      {
         dispatchEvent(new DataEvent(ButtonLine.CHEER_USER,false,false,0 + "_" + 1));
      }
      
      private function initUI() : void
      {
         this.box_32 = [];
         this.box_16 = [];
         this.box_8 = [];
         this.box_4 = [];
         this.box_2 = [];
         this.ui32Box = this.createUIBox(2,9,16,690 - 83,45,0);
         var _loc1_:Number = this.ui32Box.x + 94;
         this.ui16Box = this.createUIBox(2,46,8,582 - 85,_loc1_,18);
         _loc1_ = this.ui16Box.x + 27;
         this.ui8Box = this.createUIBox(2,124,4,519 - 85,_loc1_,60);
         _loc1_ = this.ui8Box.x + 36;
         this.ui4Box = this.createUIBox(2,280,2,457 - 85,_loc1_,132);
         this.initBox(this.ui32Box,this.ui16Box,this.ui8Box,this.ui4Box);
         var _loc2_:Line = new ButtonLine(115,1,2,Line.DOWN,2,true);
         _loc2_.x = _loc1_ + 26;
         _loc2_.y = 291;
         addChild(_loc2_);
         _loc2_.addEventListener(ButtonLine.CHEER_USER,this.cheerHandler);
         _loc2_.addEventListener(ButtonLine.LOOK_USER_FIGHTINFO,this.lookUserFightInfoHandler);
         var _loc3_:Line = new ButtonLine(115,1,2,Line.DOWN,2,true);
         _loc3_.scaleX = -1;
         _loc3_.x = _loc1_ + 478 - 90 + 4;
         _loc3_.y = 291;
         addChild(_loc3_);
         _loc3_.addEventListener(ButtonLine.CHEER_USER,this.cheerHandler);
         _loc3_.addEventListener(ButtonLine.LOOK_USER_FIGHTINFO,this.lookUserFightInfoHandler);
         this.box_2 = [_loc2_,_loc3_];
      }
      
      private function initSemifinalUI() : void
      {
         this.box_4 = [];
         this.box_2 = [];
         var _loc1_:Number = -65;
         this.ui4Box = this.createUIBox(2,30,2,635,_loc1_,88);
         this.initSemifinalBox(this.ui4Box);
         var _loc2_:Line = new ButtonLine(120,1,2,Line.DOWN,2,true);
         _loc2_.x = 220;
         _loc2_.y = 291;
         addChild(_loc2_);
         _loc2_.addEventListener(ButtonLine.CHEER_USER,this.cheerHandler);
         _loc2_.addEventListener(ButtonLine.LOOK_USER_FIGHTINFO,this.lookUserFightInfoHandler);
         var _loc3_:Line = new ButtonLine(120,1,2,Line.DOWN,2,true);
         _loc3_.scaleX = -1;
         _loc3_.x = 600;
         _loc3_.y = 291;
         addChild(_loc3_);
         _loc3_.addEventListener(ButtonLine.CHEER_USER,this.cheerHandler);
         _loc3_.addEventListener(ButtonLine.LOOK_USER_FIGHTINFO,this.lookUserFightInfoHandler);
         this.box_2 = [_loc2_,_loc3_];
      }
      
      private function initSemifinalBox(param1:UIBox) : void
      {
         var _loc3_:int = 0;
         var _loc4_:String = null;
         var _loc5_:UISkin = null;
         var _loc6_:Line = null;
         var _loc2_:int = 0;
         while(_loc2_ < 4)
         {
            _loc3_ = _loc2_ < 2 ? 1 : -1;
            _loc4_ = _loc2_ % 2 == 0 ? Line.DOWN : Line.UP;
            _loc5_ = UIManager.getUISkin("group_bg");
            _loc6_ = new HallOfLine(84,165,30,60,2,_loc4_,_loc5_);
            _loc6_.scaleX = _loc3_;
            param1.addChild(_loc6_);
            this.box_4.push(_loc6_);
            _loc2_++;
         }
      }
      
      private function initBox(param1:UIBox, param2:UIBox, param3:UIBox, param4:UIBox) : void
      {
         var _loc6_:int = 0;
         var _loc7_:String = null;
         var _loc8_:Line = null;
         var _loc5_:int = 0;
         while(_loc5_ < 32)
         {
            _loc6_ = _loc5_ < 16 ? 1 : -1;
            _loc7_ = _loc5_ % 2 == 0 ? Line.DOWN : Line.UP;
            _loc8_ = new LineSprite(84,26,31,26,2,_loc7_);
            _loc8_.scaleX = _loc6_;
            param1.addChild(_loc8_);
            this.box_32.push(_loc8_);
            if(_loc5_ < 8 || _loc5_ > 15 && _loc5_ < 24)
            {
               _loc8_ = new ButtonLine(31,45,2,_loc7_,16);
               _loc8_.scaleX = _loc6_;
               param2.addChild(_loc8_);
               this.box_16.push(_loc8_);
               if(_loc5_ < 4 || _loc5_ > 15 && _loc5_ < 20)
               {
                  _loc8_ = new ButtonLine(40,84,2,_loc7_,8);
                  _loc8_.scaleX = _loc6_;
                  param3.addChild(_loc8_);
                  this.box_8.push(_loc8_);
                  if(_loc5_ < 2 || _loc5_ > 15 && _loc5_ < 18)
                  {
                     _loc8_ = new ButtonLine(30,162,2,_loc7_,4);
                     _loc8_.scaleX = _loc6_;
                     param4.addChild(_loc8_);
                     this.box_4.push(_loc8_);
                  }
               }
            }
            _loc5_++;
         }
      }
      
      private function lookUserFightInfoHandler(param1:Event) : void
      {
         param1.stopImmediatePropagation();
         var _loc2_:int = ButtonLine(param1.target).rank;
         var _loc3_:int = int(this["box_" + _loc2_].indexOf(param1.target));
         dispatchEvent(new DataEvent(ButtonLine.LOOK_USER_FIGHTINFO,false,false,_loc3_ + "_" + _loc2_));
      }
      
      private function cheerHandler(param1:Event) : void
      {
         param1.stopImmediatePropagation();
         var _loc2_:int = ButtonLine(param1.target).rank;
         var _loc3_:int = int(this["box_" + _loc2_].indexOf(param1.target));
         dispatchEvent(new DataEvent(ButtonLine.CHEER_USER,false,false,_loc3_ + "_" + _loc2_));
      }
      
      private function createUIBox(param1:int, param2:Number, param3:int, param4:Number, param5:Number, param6:Number) : UIBox
      {
         var _loc7_:UIBox = new UIBox();
         _loc7_.type = UIBox.STYLE_ROW_STYLE;
         _loc7_.rowSpace = 3;
         _loc7_.lineMaxChildrenNumber = param1;
         _loc7_.lineSpace = param2;
         _loc7_.rowMaxChildrenNumber = param3;
         _loc7_.rowSpace = param4;
         _loc7_.x = param5;
         _loc7_.y = param6;
         _loc7_.addEventListener(ButtonLine.CHEER_USER,this.cheerHandler);
         _loc7_.addEventListener(ButtonLine.LOOK_USER_FIGHTINFO,this.lookUserFightInfoHandler);
         return addChild(_loc7_) as UIBox;
      }
      
      public function setData(param1:Object, param2:int, param3:int) : void
      {
         this._curArea = param3;
         this.resetBoxInfo();
         if(param3 >= 5)
         {
            this.initSemifinalUI();
         }
         else
         {
            this.initUI();
         }
         addChild(this.champSP);
         addChild(this.btn_flower);
         var _loc4_:ServiceChallengeProxy = AppFacade.instance.retrieveProxy(ServiceChallengeProxy.NAME) as ServiceChallengeProxy;
         var _loc5_:Boolean = _loc4_.checkTimeByCheer();
         var _loc6_:Boolean = false;
         if(param3 >= 5)
         {
            _loc6_ = param2 >= 4 || param2 == 4 && _loc4_.checkTimeInCurRankStartPK(4);
            this.checkFreshData(this.box_4,param1["info_4"],-1,-1,null,true);
            _loc6_ = param2 >= 5 || param2 == 5 && _loc4_.checkTimeInCurRankStartPK(5);
            this.checkFreshData(this.box_2,param1["info_2"],6,4,this.ui4Box,false,_loc6_);
            this.updateSemiFinalBoxStateByRank(param2,_loc5_);
         }
         else
         {
            this.checkFreshData(this.box_32,param1["info_32"],-1,-1,null,true);
            _loc6_ = param2 >= 2 || param2 == 2 && _loc4_.checkTimeInCurRankStartPK(2);
            this.checkFreshData(this.box_16,param1["info_16"],1,32,this.ui32Box,false,_loc6_);
            _loc6_ = param2 >= 3 || param2 == 3 && _loc4_.checkTimeInCurRankStartPK(3);
            this.checkFreshData(this.box_8,param1["info_8"],2,16,this.ui16Box,false,_loc6_);
            _loc6_ = param2 >= 4 || param2 == 4 && _loc4_.checkTimeInCurRankStartPK(4);
            this.checkFreshData(this.box_4,param1["info_4"],3,8,this.ui8Box,false,_loc6_);
            _loc6_ = param2 >= 5 || param2 == 5 && _loc4_.checkTimeInCurRankStartPK(5);
            this.checkFreshData(this.box_2,param1["info_2"],4,4,this.ui4Box,false,_loc6_);
            this.updateBoxStateByRank(param2,_loc5_);
         }
         this.setDescText(param1,param2,param3);
      }
      
      private function setDescText(param1:Object, param2:int, param3:int) : void
      {
         var _loc8_:String = null;
         var _loc9_:Boolean = false;
         var _loc10_:String = null;
         var _loc11_:Array = null;
         var _loc4_:ServiceChallengeProxy = AppFacade.instance.retrieveProxy(ServiceChallengeProxy.NAME) as ServiceChallengeProxy;
         var _loc5_:String = ResourceManager.getInstance().getString("Globalization","ServiceChallenge.7");
         var _loc6_:String = "";
         var _loc7_:Boolean = _loc4_.checkTimeByCheer();
         if(param1["info_1"].length > 0)
         {
            this.setChampion(param1["info_1"]);
            this.txt_state.htmlText = "<b>" + _loc5_ + "</b>";
            this.txt_state.visible = true;
            this.btn_flower.visible = false;
         }
         else
         {
            _loc8_ = PeakFightState.getcurTimeStr(MainData.getInstance().peakFightData.id,param2);
            if(param3 == 5)
            {
               this.btn_flower.visible = param2 == 7 && _loc7_;
            }
            else
            {
               this.btn_flower.visible = param2 == 5 && _loc7_;
            }
            _loc9_ = false;
            if(param2 == 5 || param3 == 5 && param2 > 6)
            {
               if(param3 == 5)
               {
                  if(param2 == 7)
                  {
                     _loc9_ = _loc4_.checkTimeBySee(7);
                  }
               }
               else if(param2 == 5)
               {
                  _loc9_ = _loc4_.checkTimeBySee(5);
               }
               if(!_loc9_)
               {
                  if(param2 == 5)
                  {
                     _loc6_ = ResourceManager.getInstance().getString("Globalization","ServiceChallenge.8");
                  }
                  else
                  {
                     _loc6_ = Globalization.getString("peakFightRank.60");
                  }
                  _loc5_ = StringUtil.substitute(ResourceManager.getInstance().getString("Globalization","ServiceChallenge.11"),_loc8_,_loc6_);
               }
               this.txt_state.htmlText = "<b>" + _loc5_ + "</b>";
               this.txt_state.visible = true;
            }
            else
            {
               if(param2 >= 7)
               {
                  _loc5_ = ResourceManager.getInstance().getString("Globalization","ServiceChallenge.7");
               }
               else
               {
                  _loc10_ = _loc4_.getStartTimeByRank(int(param2));
                  if(param2 == 5)
                  {
                     _loc6_ = ResourceManager.getInstance().getString("Globalization","ServiceChallenge.8");
                  }
                  else if(param2 == 4)
                  {
                     _loc6_ = ResourceManager.getInstance().getString("Globalization","ServiceChallenge.9");
                  }
                  else if(param2 == 6)
                  {
                     _loc6_ = Globalization.getString("peakFightRank.61");
                  }
                  else
                  {
                     _loc11_ = [32,16,8,4,2,1];
                     _loc6_ = StringUtil.substitute(ResourceManager.getInstance().getString("Globalization","ServiceChallenge.10"),_loc11_[param2]);
                  }
                  _loc5_ = StringUtil.substitute(ResourceManager.getInstance().getString("Globalization","ServiceChallenge.11"),_loc8_,_loc6_);
               }
               this.txt_state.htmlText = "<b>" + _loc5_ + "</b>";
               if(!_loc4_.checkTimeInStartPK())
               {
                  this.txt_state.visible = true;
               }
               else
               {
                  this.txt_state.visible = false;
               }
            }
         }
      }
      
      private function updateSemiFinalBoxStateByRank(param1:int, param2:Boolean, param3:Boolean = false) : void
      {
         var _loc6_:int = 0;
         if(param1 > 7)
         {
            this.txt_state.visible = param3;
            return;
         }
         var _loc4_:Array = this["box_2"];
         var _loc5_:int = int(_loc4_.length);
         if(param1 == 6)
         {
            _loc6_ = 0;
            while(_loc6_ < _loc5_)
            {
               ButtonLine(_loc4_[_loc6_]).setCheer(param2);
               ButtonLine(_loc4_[_loc6_]).setSeeState(!param2);
               _loc6_++;
            }
         }
      }
      
      private function setChampion(param1:Array) : void
      {
         if(this.box_2[0].name == param1[0].uid + "_" + param1[0].server_id)
         {
            this.box_2[0].updateState(Line.WIN);
         }
         else
         {
            this.box_2[1].updateState(Line.WIN);
         }
         this.champSP.setData(param1[0]);
         this.champSP.mouseChildren = this.champSP.mouseEnabled = false;
      }
      
      public function updateCheerInfo(param1:Array) : void
      {
         this.checkFreshData(this.box_8,param1,16);
      }
      
      public function updateBoxStateByRank(param1:int, param2:Boolean) : void
      {
         var _loc6_:int = 0;
         if(param1 >= 5 || param1 <= -1)
         {
            this.txt_state.visible = false;
            return;
         }
         var _loc3_:Array = [16,16,8,4,2,2];
         var _loc4_:Array = this["box_" + _loc3_[param1]];
         var _loc5_:int = int(_loc4_.length);
         if(param1 > 0)
         {
            _loc6_ = 0;
            while(_loc6_ < _loc5_)
            {
               ButtonLine(_loc4_[_loc6_]).setCheer(param2);
               ButtonLine(_loc4_[_loc6_]).setSeeState(!param2);
               _loc6_++;
            }
         }
      }
      
      private function checkFreshData(param1:Array, param2:Array, param3:int, param4:int = -1, param5:UIBox = null, param6:Boolean = false, param7:Boolean = false) : void
      {
         var _loc11_:UserFightInfo = null;
         var _loc12_:int = 0;
         var _loc13_:int = 0;
         var _loc14_:ServiceChallengeProxy = null;
         var _loc15_:Number = NaN;
         var _loc16_:String = null;
         var _loc17_:Date = null;
         var _loc18_:int = 0;
         var _loc19_:Line = null;
         var _loc8_:int = int(param2.length);
         var _loc9_:int = int(param1.length);
         var _loc10_:int = 0;
         while(_loc10_ < _loc9_)
         {
            param1[_loc10_] is ButtonLine && ButtonLine(param1[_loc10_]).setSeeState(param7);
            _loc11_ = param2[_loc10_];
            if(_loc11_)
            {
               _loc12_ = (this._curArea >= 5 ? 4 : 32) / _loc9_;
               _loc13_ = (_loc11_.order - 1) / _loc12_;
               Line(param1[_loc13_]).setData(_loc11_);
               param6 && Line(param1[_loc13_]).addListener();
               if(param5)
               {
                  _loc14_ = AppFacade.instance.retrieveProxy(ServiceChallengeProxy.NAME) as ServiceChallengeProxy;
                  _loc15_ = Number(TimeManager.getInstance().getTime());
                  _loc16_ = _loc14_.getEndTimeByRank(int(param3));
                  _loc17_ = ServiceChallengeState.parseStringToTime(_loc16_);
                  if(_loc15_ >= _loc17_.getTime())
                  {
                     _loc18_ = Line.WIN;
                     _loc19_ = Line(param5.getChildByName(_loc11_.uid + "_" + _loc11_.server_id));
                     if(_loc11_.final_rank == param4 || _loc11_.final_rank == 0)
                     {
                        _loc18_ = Line.LOSE;
                     }
                     _loc19_ && _loc19_.updateState(_loc18_);
                  }
               }
            }
            _loc10_++;
         }
      }
      
      private function updateLoseMC(param1:Array, param2:int, param3:UIBox) : void
      {
         var _loc6_:* = undefined;
         var _loc7_:LineSprite = null;
         var _loc4_:int = int(param1.length);
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_)
         {
            _loc6_ = param1[_loc5_];
            _loc7_ = param3.getChildByName(_loc6_.uid + "_" + _loc6_.server_id) as LineSprite;
            (_loc7_) && _loc7_.closeLoseMC();
            if(_loc6_.final_rank > param2)
            {
               _loc7_ && _loc7_.addLoseMC();
            }
            _loc5_++;
         }
      }
      
      public function resetBoxInfo() : void
      {
         var _loc1_:int = 0;
         this.clearData(this.box_32);
         this.clearData(this.box_16);
         this.clearData(this.box_8);
         this.clearData(this.box_4);
         this.clearData(this.box_2);
         this.clearBox(this.ui32Box);
         this.clearBox(this.ui16Box);
         this.clearBox(this.ui8Box);
         this.clearBox(this.ui4Box);
         if(this.box_2)
         {
            _loc1_ = 0;
            while(_loc1_ < this.box_2.length)
            {
               if(this.box_2[_loc1_])
               {
                  ButtonLine(this.box_2[_loc1_]).parent && ButtonLine(this.box_2[_loc1_]).parent.removeChild(ButtonLine(this.box_2[_loc1_]));
                  ButtonLine(this.box_2[_loc1_]).dispose();
               }
               _loc1_++;
            }
         }
         this.champSP && this.champSP.clearInfo();
      }
      
      private function clearBox(param1:UIBox) : void
      {
         param1 && param1.dispose();
      }
      
      private function clearData(param1:Array) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(param1)
         {
            _loc2_ = int(param1.length);
            _loc3_ = 0;
            while(_loc3_ < _loc2_)
            {
               Line(param1[_loc3_]).clearInfo();
               _loc3_++;
            }
         }
      }
      
      public function updateCheerNum() : void
      {
         var _loc4_:HallOfLine = null;
         var _loc1_:ServiceChallengeProxy = AppFacade.instance.retrieveProxy(ServiceChallengeProxy.NAME) as ServiceChallengeProxy;
         var _loc2_:Dictionary = _loc1_.cheerNumDic;
         var _loc3_:int = 0;
         while(_loc3_ < this.box_4.length)
         {
            if(this.box_4[_loc3_])
            {
               _loc4_ = this.box_4[_loc3_] as HallOfLine;
               _loc4_.setCheerNum(_loc2_[_loc4_.data.pid]);
            }
            _loc3_++;
         }
      }
      
      public function updateUserPop(param1:int, param2:int, param3:int) : void
      {
         var _loc6_:UserFightInfo = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc4_:ServiceChallengeProxy = AppFacade.instance.retrieveProxy(ServiceChallengeProxy.NAME) as ServiceChallengeProxy;
         var _loc5_:Dictionary = _loc4_.fitDic;
         if(_loc5_[param2 + "_" + param3])
         {
            _loc6_ = _loc5_[param2 + "_" + param3];
            _loc6_.setTotalPopular(param1);
            if(this._curArea >= 5)
            {
               _loc7_ = 0;
               while(_loc7_ < this.box_4.length)
               {
                  if(HallOfLine(this.box_4[_loc7_]).data.uid == param2 && HallOfLine(this.box_4[_loc7_]).data.server_id == param3)
                  {
                     HallOfLine(this.box_4[_loc7_]).refreshPop(_loc6_.totalPopular);
                  }
                  _loc7_++;
               }
            }
            else
            {
               _loc8_ = 0;
               while(_loc8_ < this.box_32.length)
               {
                  if(LineSprite(this.box_32[_loc8_]).data.uid == param2 && LineSprite(this.box_32[_loc8_]).data.server_id == param3)
                  {
                     LineSprite(this.box_32[_loc8_]).refreshPop(_loc6_.totalPopular);
                  }
                  _loc8_++;
               }
            }
         }
      }
   }
}

