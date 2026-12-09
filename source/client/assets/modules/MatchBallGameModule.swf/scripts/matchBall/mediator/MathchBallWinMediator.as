package matchBall.mediator
{
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import matchBall.command.MatchBallCommand;
   import matchBall.proxy.MatchBallProxy;
   import matchBall.view.MatchBallWin;
   import matchBall.view.Piece;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.SwitchButton;
   import mmo.ui.control.window.ConfirmSwitchShowWindow;
   import mmo.ui.event.ButtonEvent;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   import util.openModule;
   
   public class MathchBallWinMediator extends PirateMediator
   {
      
      public static const NAME:String = "matchBall.mediator.MathchBallWinMediator";
      
      private var curFirstPiece:Piece;
      
      private var curSecondPiece:Piece;
      
      private var final_score:Object;
      
      private var playGameScore:int;
      
      private var bigBallPoint:Point;
      
      public function MathchBallWinMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.matchWin().showHander = this.showHandler;
      }
      
      private function showHandler(param1:Object) : void
      {
         this.bigBallPoint = Point(param1);
         sendNotification(NoticeConst.CS_GET_MATCH_BALL_INFO);
      }
      
      public function matchWin() : MatchBallWin
      {
         return this.viewComponent as MatchBallWin;
      }
      
      private function buttonHandler(param1:MouseEvent) : void
      {
         switch(param1.target)
         {
            case this.matchWin().elementExgBtn:
               openModule(ModuleName.MATCH_BALL_EXCHANGE);
               break;
            case this.matchWin().elementLvUpBtn:
               openModule(ModuleName.ELEMENT_LEVELUP_MODULE);
               break;
            case this.matchWin().heroBtn:
               openModule(ModuleName.module_role_heroesPannel);
               break;
            case this.matchWin().backBtn:
         }
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = null;
         var _loc3_:String = null;
         var _loc4_:int = 0;
         var _loc5_:String = null;
         var _loc6_:int = 0;
         var _loc7_:Point = null;
         var _loc8_:Number = NaN;
         var _loc9_:XML = null;
         var _loc10_:String = null;
         var _loc11_:Array = null;
         var _loc12_:Array = null;
         var _loc13_:int = 0;
         var _loc14_:int = 0;
         var _loc15_:int = 0;
         var _loc16_:Point = null;
         var _loc17_:Piece = null;
         var _loc18_:String = null;
         var _loc19_:Piece = null;
         var _loc20_:String = null;
         var _loc21_:int = 0;
         var _loc22_:int = 0;
         var _loc23_:String = null;
         var _loc24_:int = 0;
         var _loc25_:int = 0;
         var _loc26_:Point = null;
         var _loc27_:int = 0;
         var _loc28_:Array = null;
         var _loc29_:int = 0;
         var _loc30_:Array = null;
         var _loc31_:Array = null;
         var _loc32_:int = 0;
         var _loc33_:Array = null;
         var _loc34_:int = 0;
         var _loc35_:int = 0;
         _loc2_ = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.TO_PLAY_ELEMENT_SCOREMC:
               _loc3_ = _loc2_.ballTp;
               _loc4_ = int(_loc2_.combo) - 1;
               _loc5_ = _loc4_ + "";
               _loc6_ = int(_loc2_.length);
               _loc7_ = _loc2_.np;
               _loc8_ = Number(int(_loc3_) - 1);
               _loc9_ = XmlManager.elementGameXml.children()[_loc8_];
               _loc10_ = XmlManager.getXml("element").children()[0].attribute("numcoeffi");
               _loc11_ = _loc10_.split(",");
               _loc12_ = [];
               _loc27_ = 0;
               while(_loc27_ < _loc11_.length)
               {
                  _loc28_ = _loc11_[_loc27_].split("|");
                  _loc12_.push(_loc28_);
                  _loc27_++;
               }
               _loc13_ = int(_loc12_[_loc6_ - 3][1]);
               _loc14_ = int(_loc9_.@baseIntegral);
               _loc15_ = 0;
               _loc15_ = Math.floor(_loc14_ * _loc6_ * (_loc13_ / 100));
               _loc16_ = this.matchWin().localToGlobal(_loc7_);
               _loc16_.x += 20;
               _loc16_.y -= 35;
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":"+" + _loc15_,
                  "textFormat":TextFormatLib.format_0x00FF00_14px,
                  "point":_loc16_
               });
               this.matchWin().refreshScore(_loc15_,int(_loc3_));
               break;
            case NoticeConst.SC_GET_MATCH_BALL_INFO:
               if(int(_loc2_.guidestatus) == 1)
               {
                  this.matchWin().refreshBtn.addEventListener(MouseEvent.CLICK,this.refreshHandler);
                  this.matchWin().endBtn.addEventListener(MouseEvent.CLICK,this.endHandler);
                  this.matchWin().batchBtn.addEventListener(MouseEvent.CLICK,this.batchHandler);
                  this.matchWin().threeBall.addNewGuildB = false;
               }
               else
               {
                  this.matchWin().refreshBtn.removeEventListener(MouseEvent.CLICK,this.refreshHandler);
                  this.matchWin().endBtn.removeEventListener(MouseEvent.CLICK,this.endHandler);
                  this.matchWin().batchBtn.removeEventListener(MouseEvent.CLICK,this.batchHandler);
                  this.matchWin().threeBall.addNewGuildB = true;
               }
               this.matchWin().threeBall.leftPlayNum = int(_loc2_.playtimes);
               this.matchWin().threeBall.stepNum = int(_loc2_.movetimes);
               this.matchWin().goldRefresh_num = int(_loc2_.goldrefreshtimes);
               this.matchWin().exchagneScoreNum = int(_loc2_.element_score);
               this.matchWin().threeBall.elementObj = _loc2_.va_info.matrix;
               this.matchWin().threeBall.startMatchThree();
               this.matchWin().refreshPlayNum(_loc2_);
               sendNotification(NoticeConst.REFRESH_ELEMENTSYS_NUM,_loc2_);
               this.matchWin().threeBall.endPointFinal = this.bigBallPoint;
               break;
            case NoticeConst.TO_MOVE_MATCH_BALL:
               _loc17_ = Piece(_loc2_.fir);
               this.curFirstPiece = _loc17_;
               _loc18_ = _loc17_.col + "," + _loc17_.row;
               _loc19_ = Piece(_loc2_.sec);
               this.curSecondPiece = _loc19_;
               _loc20_ = _loc19_.col + "," + _loc19_.row;
               this.matchWin().threeBall.ballCanMoveBoolen = false;
               sendNotification(NoticeConst.CS_TO_MOVE_MATCH_BALL,{
                  "findex":_loc18_,
                  "sindex":_loc20_
               });
               break;
            case NoticeConst.SC_TO_MOVE_MATCH_BALL:
               if(_loc2_.err == "ok")
               {
                  this.matchWin().threeBall.makeSwap(this.curFirstPiece,this.curSecondPiece);
                  this.matchWin().threeBall.leftPlayNum = int(_loc2_.data.playtimes);
                  this.matchWin().threeBall.stepNum = int(_loc2_.data.movetimes);
                  sendNotification(NoticeConst.REFRESH_ELEMENTSYS_NUM,_loc2_.data);
                  if(this.matchWin().threeBall.addNewGuildB)
                  {
                     this.matchWin().threeBall.addNewGuildB = false;
                     this.matchWin().threeBall.removeNewGuildIcon();
                     this.matchWin().threeBall.addBlackSpPiece(true);
                     this.matchWin().addNewGuildIcon(270,45,Globalization.getString("elementSys.24"));
                     this.matchWin().addNewGuildTimer();
                     sendNotification(NoticeConst.ELEMENT_END_GUILD);
                     this.matchWin().refreshBtn.addEventListener(MouseEvent.CLICK,this.refreshHandler);
                     this.matchWin().endBtn.addEventListener(MouseEvent.CLICK,this.endHandler);
                     this.matchWin().batchBtn.addEventListener(MouseEvent.CLICK,this.batchHandler);
                  }
                  if(_loc2_.data.stauts == 1)
                  {
                     this.playGameScore = int(_loc2_.data.element_score) - this.matchWin().element_Score;
                     sendNotification(NoticeConst.REFRESH_ELEMENTSYS_NUM,_loc2_.data);
                     this.matchWin().threeBall.matrixIndex = 0;
                     this.matchWin().threeBall.matrixArr = _loc2_.data.clearData;
                     this.matchWin().threeBall.comboCount = 0;
                     this.matchWin().buttonEnalbeClick(false);
                     this.matchWin().threeBall.begainMatrixArrValue();
                     this.final_score = _loc2_.data.final_stone_score;
                  }
                  else
                  {
                     if(_loc2_.data.element_score)
                     {
                        this.playGameScore = int(_loc2_.data.element_score) - this.matchWin().element_Score;
                        _loc29_ = int(XmlManager.getXml("element").children()[0].attribute("limitPower"));
                        if(this.playGameScore <= _loc29_)
                        {
                           sendNotification(NoticeConst.POP_TEXT_TIPS,{
                              "text":StringUtil.substitute(Globalization.getString("elementSys.14"),_loc29_),
                              "textFormat":TextFormatLib.format_0xf12bfd_18px
                           });
                        }
                     }
                     this.matchWin().threeBall.ballCanMoveBoolen = true;
                  }
                  this.matchWin().refreshPlayNum(_loc2_.data);
               }
               break;
            case NoticeConst.SC_TO_ENDCUR_MATCHGAME:
               this.matchWin().threeBall.leftPlayNum = int(_loc2_.playtimes);
               this.matchWin().threeBall.stepNum = int(_loc2_.movetimes);
               this.playGameScore = int(_loc2_.element_score) - this.matchWin().element_Score;
               this.matchWin().refreshPlayNum(_loc2_);
               this.matchWin().buttonEnalbeClick(false);
               if(int(_loc2_.stauts) == 1)
               {
                  this.matchWin().threeBall.matrixIndex = 0;
                  this.matchWin().threeBall.matrixArr = _loc2_.clearData;
                  this.matchWin().threeBall.comboCount = 0;
                  this.matchWin().threeBall.begainMatrixArrValue();
               }
               this.final_score = _loc2_.final_stone_score;
               sendNotification(NoticeConst.REFRESH_ELEMENTSYS_NUM,_loc2_);
               break;
            case NoticeConst.STAGE_RESIZE:
               this.matchWin().stageResize();
               break;
            case NoticeConst.BATCH_ELEMENTBALL_GAME:
               this.matchWin().threeBall.elementObj = _loc2_.va_info.matrix;
               _loc21_ = int(_loc2_.element_score) - this.matchWin().element_Score;
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":StringUtil.substitute(Globalization.getString("elementSys.11"),_loc21_),
                  "textFormat":TextFormatLib.format_0xf12bfd_18px
               });
               this.matchWin().refreshPlayNum(_loc2_);
               this.matchWin().threeBall.leftPlayNum = int(_loc2_.playtimes);
               sendNotification(NoticeConst.REFRESH_ELEMENTSYS_NUM,_loc2_);
               this.matchWin().threeBall.batchBurnMCPlayB = true;
               this.matchWin().threeBall.batchBurnBallMC();
               this.matchWin().threeBall.stepNum = int(_loc2_.movetimes);
               break;
            case NoticeConst.SC_FRESHELEMENT_BALLGAME:
               this.matchWin().goldRefresh_num = int(_loc2_.goldrefreshtimes);
               this.matchWin().threeBall.elementObj = _loc2_.va_info.matrix;
               this.matchWin().refreshNumLb.text = Globalization.getString("elementSys.9") + int(_loc2_.refreshtimes);
               this.matchWin().refresh_num = int(_loc2_.refreshtimes);
               this.matchWin().threeBall.refreshGrid();
               this.setBtnClick(true);
               sendNotification(NoticeConst.REFRESH_ELEMENTSYS_NUM,_loc2_);
               break;
            case NoticeConst.REFRESH_FINAL_ELEMENT_SCORE:
               _loc22_ = int(_loc2_);
               _loc23_ = XmlManager.getXml("element").children()[0].attribute("comboReward");
               _loc24_ = int(XmlManager.getXml("element").children()[0].attribute("limitPower"));
               _loc25_ = this.playGameScore;
               if(this.playGameScore <= _loc24_)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":StringUtil.substitute(Globalization.getString("elementSys.14"),_loc24_),
                     "textFormat":TextFormatLib.format_0xf12bfd_18px
                  });
               }
               else
               {
                  _loc30_ = _loc23_.split(",");
                  _loc31_ = [];
                  _loc32_ = 0;
                  while(_loc32_ < _loc30_.length)
                  {
                     _loc33_ = _loc30_[_loc32_].split("|");
                     _loc31_.push(_loc33_);
                     _loc32_++;
                  }
                  if(_loc22_ != 0 && _loc22_ >= 2)
                  {
                     if(_loc22_ > _loc31_.length)
                     {
                        _loc22_ = _loc31_.length + 1;
                     }
                     _loc34_ = _loc22_ - 2;
                     _loc35_ = int(_loc31_[_loc34_][1]);
                     _loc25_ = this.playGameScore;
                     this.playGameScore -= _loc35_;
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":StringUtil.substitute(Globalization.getString("elementSys.13"),this.playGameScore,_loc35_),
                        "textFormat":TextFormatLib.format_0xf12bfd_18px
                     });
                  }
                  else
                  {
                     _loc25_ = this.playGameScore;
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":StringUtil.substitute(Globalization.getString("elementSys.14"),this.playGameScore),
                        "textFormat":TextFormatLib.format_0xf12bfd_18px
                     });
                  }
               }
               _loc26_ = new Point();
               _loc26_.x = this.bigBallPoint.x + 165;
               _loc26_.y = this.bigBallPoint.y;
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":"+" + _loc25_,
                  "textFormat":TextFormatLib.format_0xFFF000_18px,
                  "point":_loc26_
               });
               this.matchWin().buttonEnalbeClick(true);
               this.matchWin().threeBall.ballCanMoveBoolen = true;
               this.matchWin().resetScoreNumFinal();
               break;
            case NoticeConst.ELEMENT_CHANGEBTN_CLICK:
               this.setBtnClick(true);
         }
      }
      
      private function setBtnClick(param1:Boolean) : void
      {
         this.matchWin().refreshBtn.mouseChildren = param1;
         this.matchWin().refreshBtn.mouseEnabled = param1;
         this.matchWin().batchBtn.mouseChildren = param1;
         this.matchWin().batchBtn.mouseEnabled = param1;
         this.matchWin().endBtn.mouseChildren = param1;
         this.matchWin().endBtn.mouseEnabled = param1;
      }
      
      private function endHandler(param1:MouseEvent) : void
      {
         if(this.matchWin().threeBall.leftPlayNum == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("elementSys.3"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(this.matchWin().threeBall.lookForMatches().length >= 1)
         {
            this.setBtnClick(false);
            this.matchWin().threeBall.ballCanMoveBoolen = false;
            sendNotification(NoticeConst.CS_TO_ENDCUR_MATCHGAME,false);
            return;
         }
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("elementSys.10"),
            "textFormat":TextFormatLib.format_0xFF0000_12px
         });
      }
      
      private function refreshHandler(param1:MouseEvent) : void
      {
         var _confirmPOP:Function;
         var refreshCostGold:int = 0;
         var addGold:int = 0;
         var curCost:int = 0;
         var e:MouseEvent = param1;
         if(this.matchWin().threeBall.leftPlayNum == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("elementSys.3"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(this.matchWin().threeBall.stepNum != this.matchWin().totalStepNum)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("elementSys.18"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(this.matchWin().refresh_num > 0)
         {
            this.setBtnClick(false);
            sendNotification(NoticeConst.CS_FRESHELEMENT_BALLGAME,{
               "type":1,
               "cost":0
            });
         }
         else
         {
            refreshCostGold = int(XmlManager.getXml("element").children().attribute("refreshCost"));
            addGold = int(XmlManager.getXml("element").children().attribute("goldAdd"));
            curCost = refreshCostGold + this.matchWin().goldRefresh_num * addGold;
            if(curCost > MainData.getInstance().userData.gold_num)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":StringUtil.substitute(Globalization.getString("elementSys.29"),curCost),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
            if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.NODE_ELEMENT_REFRESH))
            {
               this.setBtnClick(false);
               sendNotification(NoticeConst.CS_FRESHELEMENT_BALLGAME,{
                  "type":2,
                  "cost":curCost
               });
            }
            else
            {
               _confirmPOP = function(param1:String, param2:String, param3:int, param4:String = ""):void
               {
                  var pop:ConfirmSwitchShowWindow = null;
                  var dt:Array = null;
                  var _check:Function = null;
                  var _confirmCallback:Function = null;
                  var popTXT:String = param1;
                  var note:String = param2;
                  var node:int = param3;
                  var onlyName:String = param4;
                  _check = function():void
                  {
                     dt = MainData.getInstance().closeGoldNoticeData.setCloseGoldNotic(node,(pop.cbAlertAgain as SwitchButton).isCheck);
                     sendNotification(NoticeConst.CS_SET_COSTNOTICE,dt);
                  };
                  _confirmCallback = function():void
                  {
                     setBtnClick(false);
                     sendNotification(NoticeConst.CS_FRESHELEMENT_BALLGAME,{
                        "type":2,
                        "cost":curCost
                     });
                  };
                  pop = PopUpCenter.confirmSwitchShowWin(getViewComponent() as UISprite,onlyName,popTXT + "\r\n",_confirmCallback,null,0,false);
                  (pop.cbAlertAgain as SwitchButton).addEventListener(ButtonEvent.Button_Update,_check);
               };
               _confirmPOP(StringUtil.substitute(Globalization.getString("elementSys.12"),curCost),NoticeConst.CS_FRESHELEMENT_BALLGAME,CloseNoticeFuncNode.NODE_ELEMENT_REFRESH);
            }
         }
      }
      
      private function batchHandler(param1:MouseEvent) : void
      {
         var batchCostGold:int;
         var _confirmPOP:Function;
         var curScore:int = 0;
         var lastScore:int = 0;
         var e:MouseEvent = param1;
         var needVipLv:int = int(XmlManager.getXml("element").children().attribute("batchNeedVip"));
         if(needVipLv > MainData.getInstance().userData.vip)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("groupwar.47"),needVipLv),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(this.matchWin().threeBall.leftPlayNum == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("elementSys.3"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(this.matchWin().threeBall.stepNum != this.matchWin().totalStepNum)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("elementSys.16"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         batchCostGold = int(XmlManager.getXml("element").children().attribute("batchGoldCost"));
         if(batchCostGold > MainData.getInstance().userData.gold_num)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("elementSys.29"),batchCostGold),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.NODE_ELEMENT_BATCH))
         {
            this.setBtnClick(false);
            sendNotification(NoticeConst.CS_TO_ENDCUR_MATCHGAME,true);
         }
         else
         {
            _confirmPOP = function(param1:String, param2:String, param3:int, param4:String = ""):void
            {
               var pop:ConfirmSwitchShowWindow = null;
               var dt:Array = null;
               var _check:Function = null;
               var _confirmCallback:Function = null;
               var popTXT:String = param1;
               var note:String = param2;
               var node:int = param3;
               var onlyName:String = param4;
               _check = function():void
               {
                  dt = MainData.getInstance().closeGoldNoticeData.setCloseGoldNotic(node,(pop.cbAlertAgain as SwitchButton).isCheck);
                  sendNotification(NoticeConst.CS_SET_COSTNOTICE,dt);
               };
               _confirmCallback = function():void
               {
                  setBtnClick(false);
                  sendNotification(NoticeConst.CS_TO_ENDCUR_MATCHGAME,true);
               };
               pop = PopUpCenter.confirmSwitchShowWin(getViewComponent() as UISprite,onlyName,popTXT + "\r\n",_confirmCallback,null,0,false);
               (pop.cbAlertAgain as SwitchButton).addEventListener(ButtonEvent.Button_Update,_check);
            };
            curScore = this.reArrType();
            lastScore = Math.floor(curScore * int(XmlManager.getXml("element").children().attribute("batchRate")) / 100);
            _confirmPOP(StringUtil.substitute(Globalization.getString("elementSys.1"),batchCostGold,lastScore),NoticeConst.CS_TO_ENDCUR_MATCHGAME,CloseNoticeFuncNode.NODE_ELEMENT_BATCH);
         }
      }
      
      private function reArrType() : int
      {
         var typeArr1:Array = this.matchWin().threeBall.batchScoreArr.filter(function(param1:int, param2:int, param3:Array):Boolean
         {
            return param1 == 1 ? true : false;
         });
         var typeArr2:Array = this.matchWin().threeBall.batchScoreArr.filter(function(param1:int, param2:int, param3:Array):Boolean
         {
            return param1 == 2 ? true : false;
         });
         var typeArr3:Array = this.matchWin().threeBall.batchScoreArr.filter(function(param1:int, param2:int, param3:Array):Boolean
         {
            return param1 == 3 ? true : false;
         });
         var typeArr4:Array = this.matchWin().threeBall.batchScoreArr.filter(function(param1:int, param2:int, param3:Array):Boolean
         {
            return param1 == 4 ? true : false;
         });
         var typeArr5:Array = this.matchWin().threeBall.batchScoreArr.filter(function(param1:int, param2:int, param3:Array):Boolean
         {
            return param1 == 5 ? true : false;
         });
         var typeArr6:Array = this.matchWin().threeBall.batchScoreArr.filter(function(param1:int, param2:int, param3:Array):Boolean
         {
            return param1 == 6 ? true : false;
         });
         var typeScore1:int = this.getTypeScore(1,typeArr1);
         var typeScore2:int = this.getTypeScore(2,typeArr2);
         var typeScore3:int = this.getTypeScore(3,typeArr3);
         var typeScore4:int = this.getTypeScore(4,typeArr4);
         var typeScore5:int = this.getTypeScore(5,typeArr5);
         var typeScore6:int = this.getTypeScore(6,typeArr6);
         return typeScore1 + typeScore2 + typeScore3 + typeScore4 + typeScore5 + typeScore6;
      }
      
      private function getTypeScore(param1:int, param2:Array) : int
      {
         var curScore:int;
         var baseValue:int;
         var perCent:int = 0;
         var type:int = param1;
         var typeArr:Array = param2;
         if(typeArr.length < 3)
         {
            return 0;
         }
         curScore = 0;
         baseValue = int(XmlManager.elementGameXml.children().(@id == type).attribute("baseIntegral"));
         perCent = int(XmlManager.elementGameXml.children().(@id == type).attribute("exchangeRate"));
         curScore = Math.floor(typeArr.length * baseValue / perCent);
         return curScore;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.TO_PLAY_ELEMENT_SCOREMC,NoticeConst.SC_GET_MATCH_BALL_INFO,NoticeConst.TO_MOVE_MATCH_BALL,NoticeConst.SC_TO_MOVE_MATCH_BALL,NoticeConst.SC_TO_ENDCUR_MATCHGAME,NoticeConst.BATCH_ELEMENTBALL_GAME,NoticeConst.SC_FRESHELEMENT_BALLGAME,NoticeConst.REFRESH_FINAL_ELEMENT_SCORE,NoticeConst.ELEMENT_CHANGEBTN_CLICK];
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_GET_MATCH_BALL_INFO,MatchBallCommand);
         facade.registerCommand(NoticeConst.CS_ADD_BALL_INFO,MatchBallCommand);
         facade.registerCommand(NoticeConst.CS_TO_MOVE_MATCH_BALL,MatchBallCommand);
         facade.registerCommand(NoticeConst.CS_TO_ENDCUR_MATCHGAME,MatchBallCommand);
         facade.registerCommand(NoticeConst.CS_FRESHELEMENT_BALLGAME,MatchBallCommand);
         facade.registerProxy(new MatchBallProxy());
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy(MatchBallProxy.NAME);
         facade.removeCommand(NoticeConst.CS_INTEGRAL_GETSCORE_BACK);
         facade.removeCommand(NoticeConst.CS_ADD_BALL_INFO);
         facade.removeCommand(NoticeConst.CS_TO_MOVE_MATCH_BALL);
         facade.removeCommand(NoticeConst.CS_TO_ENDCUR_MATCHGAME);
         facade.removeCommand(NoticeConst.CS_FRESHELEMENT_BALLGAME);
         super.onRemove();
      }
   }
}

