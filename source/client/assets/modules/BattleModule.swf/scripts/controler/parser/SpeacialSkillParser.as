package controler.parser
{
   import battleConfig.BattleConfiger;
   import controler.BattleConstNames;
   import controler.animation.ADT.AttackADT;
   import controler.animation.ADT.DefenseADT;
   import controler.animation.ADT.DefenseADTList;
   import controler.animation.baseAction.BaseAction;
   import controler.animation.baseAction.BaseActionForHpChangeEvent;
   import controler.animation.baseAction.BaseActionForIgnoreAnimationToRole;
   import controler.animation.baseAction.BaseActionForModifyPlayer;
   import controler.animation.baseAction.BaseActionForPlayAnimation;
   import controler.animation.baseAction.BaseActionForPlayComplexAnimation;
   import controler.animation.baseAction.BaseActionForPlayKillBar;
   import controler.animation.baseAction.BaseActionForPlayerDeadAnimation;
   import controler.animation.baseAction.BaseActionForPlayerMoveBack;
   import controler.animation.baseAction.BaseActionForPlayerMoveTo;
   import controler.animation.baseAction.BaseActionForRageChange;
   import controler.animation.baseAction.BaseActionForRemoteMulityUnderAttackThenStand;
   import controler.animation.baseAction.BaseActionForShowActionType;
   import controler.animation.baseAction.BaseActionForShowMulityAttackTotalDamageAnimation;
   import controler.animation.baseAction.BaseActionForShowSkillName;
   import controler.animation.baseAction.BaseActionForUnderAttackThenStand;
   import controler.animation.baseAction.IAction;
   import controler.animation.control.AbActionRunner;
   import controler.animation.control.MulityAttackRunner;
   import controler.animation.control.MulityRemoteAttackRunner;
   import controler.animation.control.MulityRowsRageSkillRunner;
   import controler.animation.control.RunInOneTime;
   import controler.animation.control.RunInOneTimeForIgnoreableActions;
   import controler.animation.control.RunOneByOne;
   import controler.animation.control.RunOneByOneIndeed;
   import display.grid.Parallelogram;
   import flash.geom.Point;
   import game.data.skill.SkillAndBuffXMLManager;
   import mmo.Config;
   import mmo.ui.control.PopUpCenter;
   import model.PlayerListModel;
   import model.PlayerModel;
   import sourceManager.SourceManager;
   
   public class SpeacialSkillParser
   {
      
      public function SpeacialSkillParser()
      {
         super();
      }
      
      public static function getRageSkillRowAttackAction(param1:AttackADT, param2:DefenseADTList, param3:Boolean = true) : RunOneByOneIndeed
      {
         var _loc5_:PlayerModel = null;
         var _loc6_:BaseActionForPlayerMoveTo = null;
         var _loc7_:BaseActionForPlayerMoveBack = null;
         var _loc8_:String = null;
         var _loc9_:RunInOneTimeForIgnoreableActions = null;
         var _loc10_:PlayerModel = null;
         var _loc11_:BaseActionForIgnoreAnimationToRole = null;
         var _loc12_:MulityRowsRageSkillRunner = null;
         var _loc13_:String = null;
         var _loc14_:Parallelogram = null;
         var _loc15_:Boolean = false;
         var _loc16_:int = 0;
         var _loc17_:BaseActionForPlayComplexAnimation = null;
         var _loc18_:RunInOneTime = null;
         var _loc19_:RunInOneTime = null;
         var _loc20_:RunInOneTime = null;
         var _loc21_:Vector.<DefenseADT> = null;
         var _loc22_:int = 0;
         var _loc23_:int = 0;
         var _loc24_:int = 0;
         var _loc25_:int = 0;
         var _loc26_:int = 0;
         var _loc27_:BaseActionForModifyPlayer = null;
         var _loc28_:BaseActionForShowSkillName = null;
         var _loc29_:BaseActionForModifyPlayer = null;
         var _loc30_:int = 0;
         var _loc31_:Point = null;
         var _loc32_:MovePostionData = null;
         var _loc33_:PlayerModel = null;
         var _loc34_:IAction = null;
         var _loc35_:IAction = null;
         var _loc36_:IAction = null;
         var _loc37_:IAction = null;
         var _loc38_:AbActionRunner = null;
         var _loc39_:BaseActionForPlayKillBar = null;
         var _loc40_:IAction = null;
         var _loc41_:IAction = null;
         var _loc42_:IAction = null;
         var _loc4_:RunOneByOneIndeed = new RunOneByOneIndeed();
         if(Boolean(param1) && param1.hasSkill)
         {
            if(Boolean(param2.beAttackList) && param2.beAttackList.length > 0)
            {
               _loc5_ = PlayerListModel.instance.indexPlayer(param2.beAttackList[0].uid);
            }
            _loc8_ = SkillAndBuffXMLManager.indexSkillFireUpEffectName(param1.skillID);
            if(_loc8_ != null && _loc8_ != "" && SourceManager.instance.hasDefine(_loc8_))
            {
               _loc9_ = new RunInOneTimeForIgnoreableActions();
               _loc11_ = new BaseActionForIgnoreAnimationToRole(param1.actorID,_loc8_);
               _loc9_.pushOneCommand(_loc11_);
            }
            _loc10_ = PlayerListModel.instance.indexPlayer(param1.actorID);
            if(_loc10_ == null)
            {
               Config.clientDebug && PopUpCenter.alertWin("SpeacialSkillParser.getRageSkillRowAttackAction->找不到攻击者模型->::bug id : 2012-2-3 16:00:17");
               throw new Error("SpeacialSkillParser.getRageSkillRowAttackAction->找不到攻击者模型->::bug id : 2012-2-3 16:00:17");
            }
            _loc12_ = new MulityRowsRageSkillRunner();
            _loc13_ = SourceManager.instance.getRoleRageActionName(_loc10_.materialName);
            _loc15_ = Boolean(SkillAndBuffXMLManager.skillNeedRemove(param1.skillID));
            _loc16_ = int(SkillAndBuffXMLManager.indexSkillActionPotion(param1.skillID));
            if(_loc16_ == 3)
            {
               _loc14_ = PlayerListModel.instance.grid.centerPoint(_loc10_.postion);
            }
            else if(_loc16_ == BattleConstNames.SAME_LINE_SELF_FIX || _loc16_ == BattleConstNames.SAME_LINE_ARMY_FIX)
            {
               _loc30_ = BaseAttackParse.getMoveFix(_loc16_);
               if(_loc16_ == BattleConstNames.SAME_LINE_SELF_FIX)
               {
                  _loc14_ = PlayerListModel.instance.grid.sameLineSelfFixed(_loc10_.postion,param1.underAttackers,_loc30_);
               }
               else
               {
                  _loc14_ = PlayerListModel.instance.grid.sameLineArmyFixed(_loc10_.postion,param1.underAttackers);
               }
            }
            else
            {
               _loc31_ = _loc10_.postion.attackerIndex;
               _loc14_ = PlayerListModel.instance.grid.index(_loc31_.x,_loc31_.y);
            }
            if(_loc15_)
            {
               _loc32_ = BaseAttackParse.generateAttackMoveActionData(param1,param2);
               _loc6_ = BaseAttackParse.getMoveToAction(_loc10_.id,_loc32_.moveToStart,_loc32_.moveToEnd,_loc32_.moveToYIndex);
               _loc7_ = BaseAttackParse.getMoveBackAction(_loc10_.id,_loc32_.moveBackStart,_loc32_.moveBackEnd,_loc32_.moveBackYIndex);
            }
            _loc17_ = new BaseActionForPlayComplexAnimation(_loc13_,_loc14_,param1.actorID,param1.round);
            _loc18_ = new RunInOneTime();
            _loc19_ = new RunInOneTime();
            _loc20_ = new RunInOneTime();
            _loc21_ = param2.beAttackList;
            _loc22_ = int(_loc21_.length);
            _loc23_ = -1;
            _loc24_ = 1;
            _loc26_ = 0;
            while(_loc26_ < _loc22_)
            {
               _loc33_ = PlayerListModel.instance.indexPlayer(_loc21_[_loc26_].uid);
               _loc34_ = BaseDefenseParse.getOneUnderAttackerActions(_loc21_[_loc26_],param1,BattleConfiger.showAnimation);
               if(Boolean(_loc21_[_loc26_]) && _loc21_[_loc26_].buffInfo.hasBuffInfo)
               {
                  _loc35_ = BuffParse.getBuffCommand(_loc21_[_loc26_].buffInfo,BattleConstNames.BUFF_BEFOR_ACTION,_loc33_.playerUI,0,0,null);
                  _loc36_ = BuffParse.getBuffCommand(_loc21_[_loc26_].buffInfo,BattleConstNames.BUFF_WHEN_ACTION,_loc33_.playerUI,0,0,null);
                  _loc37_ = BuffParse.getBuffCommand(_loc21_[_loc26_].buffInfo,BattleConstNames.BUFF_AFTER_ACTION,_loc33_.playerUI,0,0,null);
               }
               if(_loc33_.teamid == 1)
               {
                  if(_loc33_.playerUI.position.xIndex == 2)
                  {
                     if(_loc18_ == null)
                     {
                        _loc18_ = new RunInOneTime();
                     }
                     _loc18_.pushOneCommand(_loc34_);
                     _loc38_ = _loc18_;
                  }
                  else if(_loc33_.playerUI.position.xIndex == 1)
                  {
                     if(_loc19_ == null)
                     {
                        _loc19_ = new RunInOneTime();
                     }
                     _loc19_.pushOneCommand(_loc34_);
                     _loc38_ = _loc19_;
                  }
                  else
                  {
                     if(_loc20_ == null)
                     {
                        _loc20_ = new RunInOneTime();
                     }
                     _loc20_.pushOneCommand(_loc34_);
                     _loc38_ = _loc20_;
                  }
               }
               else if(_loc33_.playerUI.position.xIndex == 5)
               {
                  if(_loc18_ == null)
                  {
                     _loc18_ = new RunInOneTime();
                  }
                  _loc18_.pushOneCommand(_loc34_);
                  _loc38_ = _loc18_;
               }
               else if(_loc33_.playerUI.position.xIndex == 6)
               {
                  if(_loc19_ == null)
                  {
                     _loc19_ = new RunInOneTime();
                  }
                  _loc19_.pushOneCommand(_loc34_);
                  _loc38_ = _loc19_;
               }
               else
               {
                  if(_loc20_ == null)
                  {
                     _loc20_ = new RunInOneTime();
                  }
                  _loc20_.pushOneCommand(_loc34_);
                  _loc38_ = _loc20_;
               }
               if(_loc38_ != null)
               {
                  if(_loc35_ != null)
                  {
                     _loc38_.pushOneCommand(_loc35_);
                  }
                  if(_loc36_ != null)
                  {
                     _loc38_.pushOneCommand(_loc36_);
                  }
                  if(_loc37_ != null)
                  {
                     _loc38_.pushOneCommand(_loc37_);
                  }
               }
               _loc26_++;
            }
            _loc27_ = new BaseActionForModifyPlayer(_loc10_.id,false);
            _loc4_.pushOneCommand(_loc27_);
            if(_loc6_ != null)
            {
               _loc4_.pushOneCommand(_loc6_);
            }
            if(_loc9_ != null)
            {
               _loc4_.pushOneCommand(_loc9_);
            }
            _loc12_.firestLineActions = _loc18_;
            _loc12_.secondLineActions = _loc19_;
            _loc12_.thirdLineActions = _loc20_;
            _loc12_.eventSource = _loc17_;
            if(BattleConfiger.getInstance().isRageSkill(param1.skillID))
            {
               _loc10_ = PlayerListModel.instance.indexPlayer(param1.actorID);
               if(SourceManager.instance.hasKillBanner(_loc10_.materialName))
               {
                  _loc39_ = new BaseActionForPlayKillBar();
                  _loc39_.defenseADT = param2;
                  _loc39_.uid = param1.actorID;
                  _loc4_.pushOneCommand(_loc39_);
               }
            }
            _loc28_ = new BaseActionForShowSkillName(SourceManager.instance.userInfoLayer,param1.skillID,param1.actorID);
            _loc4_.pushOneCommand(_loc28_);
            _loc4_.pushOneCommand(_loc12_);
            if(_loc7_ != null)
            {
               _loc4_.pushOneCommand(_loc7_);
            }
            _loc29_ = new BaseActionForModifyPlayer(_loc10_.id,true,SourceManager.instance.warLayer);
            _loc4_.pushOneCommand(_loc29_);
            if(param3)
            {
               _loc40_ = BuffParse.getBuffCommand(param1.buffInfo,BattleConstNames.BUFF_BEFOR_ACTION,_loc10_.playerUI,0,0,null);
               _loc41_ = BuffParse.getBuffCommand(param1.buffInfo,BattleConstNames.BUFF_WHEN_ACTION,_loc10_.playerUI,0,0,null);
               _loc42_ = BuffParse.getBuffCommand(param1.buffInfo,BattleConstNames.BUFF_AFTER_ACTION,_loc10_.playerUI,0,0,null);
               if(Boolean(_loc40_) && Boolean(_loc40_ as AbActionRunner) && (_loc40_ as AbActionRunner).actionNumer > 0)
               {
                  _loc4_.pushOneCommand(_loc40_);
               }
               if(Boolean(_loc41_) && Boolean(_loc41_ as AbActionRunner) && (_loc41_ as AbActionRunner).actionNumer > 0)
               {
                  _loc4_.pushOneCommand(_loc41_);
               }
               if(Boolean(_loc42_) && Boolean(_loc42_ as AbActionRunner) && (_loc42_ as AbActionRunner).actionNumer > 0)
               {
                  _loc4_.pushOneCommand(_loc42_);
               }
            }
         }
         return _loc4_;
      }
      
      public static function getComplexSkillRowRageActions(param1:AttackADT, param2:DefenseADTList, param3:uint) : RunOneByOneIndeed
      {
         var _loc12_:IAction = null;
         var _loc13_:AttackADT = null;
         var _loc14_:IAction = null;
         var _loc15_:IAction = null;
         var _loc16_:IAction = null;
         var _loc17_:RunOneByOne = null;
         var _loc18_:IAction = null;
         var _loc19_:BaseActionForRageChange = null;
         var _loc4_:RunOneByOneIndeed = new RunOneByOneIndeed();
         var _loc5_:PlayerModel = PlayerListModel.instance.indexPlayer(param1.actorID);
         var _loc6_:Vector.<AttackADT> = new Vector.<AttackADT>();
         var _loc7_:Vector.<DefenseADTList> = new Vector.<DefenseADTList>();
         _loc6_.push(param1);
         _loc7_.push(param2);
         var _loc8_:int = int(param2.subDenfseCommand.length);
         if(Boolean(param1.buffInfo) && param1.buffInfo.hasBuffInfo)
         {
            _loc12_ = BuffParse.generateTypeAllBuffCommands(param1,param2,BattleConstNames.BUFF_BEFOR_ACTION);
            _loc4_.pushOneCommand(_loc12_);
         }
         var _loc9_:int = 0;
         while(_loc9_ < _loc8_)
         {
            _loc13_ = new AttackADT();
            _loc13_.attackData = param2.subDenfseCommand[_loc9_].data;
            if(param1.skillID != param3)
            {
               _loc6_.push(_loc13_);
               _loc7_.push(param2.subDenfseCommand[_loc9_]);
            }
            else
            {
               _loc6_.unshift(_loc13_);
               _loc7_.unshift(param2.subDenfseCommand[_loc9_]);
            }
            _loc9_++;
         }
         var _loc10_:RunOneByOneIndeed = SpeacialSkillParser.getRageSkillRowAttackAction(_loc6_[0],_loc7_[0],false);
         _loc4_.pushOneCommand(_loc10_);
         _loc6_.shift();
         _loc7_.shift();
         if(Boolean(param1.buffInfo) && param1.buffInfo.hasBuffInfo)
         {
            _loc14_ = BuffParse.getBuffCommand(param1.buffInfo,BattleConstNames.BUFF_WHEN_ACTION,_loc5_.playerUI,0,0,null);
            _loc4_.pushOneCommand(_loc14_);
         }
         if(Boolean(param1.buffInfo) && param1.buffInfo.hasBuffInfo)
         {
            _loc15_ = BuffParse.generateTypeAllBuffCommands(param1,param2,BattleConstNames.BUFF_AFTER_ACTION);
            _loc4_.pushOneCommand(_loc15_);
         }
         var _loc11_:int = 0;
         while(_loc11_ < _loc6_.length)
         {
            _loc16_ = BuffParse.generateTypeAllBuffCommands(_loc6_[_loc11_],_loc7_[_loc11_],BattleConstNames.BUFF_BEFOR_ACTION);
            _loc4_.pushOneCommand(_loc16_);
            _loc17_ = new RunOneByOne();
            BaseDefenseParse.generateDefenseCommand(_loc6_[_loc11_],_loc7_[_loc11_],_loc17_);
            _loc4_.pushOneCommand(_loc17_);
            _loc18_ = BuffParse.generateTypeAllBuffCommands(_loc6_[_loc11_],_loc7_[_loc11_],BattleConstNames.BUFF_AFTER_ACTION);
            if(_loc18_ != null && Boolean(_loc18_ as AbActionRunner))
            {
               _loc4_.pushOneCommand(_loc18_);
            }
            if(Boolean(_loc6_[_loc11_]) && _loc6_[_loc11_].rage != 0)
            {
               _loc19_ = new BaseActionForRageChange();
               !_loc19_ && (_loc19_);
               _loc19_.pushRageData(_loc6_[_loc11_].actorID,_loc6_[_loc11_].rage);
               _loc6_[_loc11_].resetRage();
            }
            if(_loc19_)
            {
               _loc4_.pushOneCommand(_loc19_);
            }
            _loc11_++;
         }
         return _loc4_;
      }
      
      public static function getOneEffectAttackOneTargetMulityTimesRemoteActions(param1:AttackADT, param2:DefenseADTList) : RunOneByOneIndeed
      {
         var _loc4_:PlayerModel = null;
         var _loc7_:MulityRemoteAttackRunner = null;
         var _loc9_:BaseActionForPlayerMoveTo = null;
         var _loc10_:BaseActionForPlayerMoveBack = null;
         var _loc16_:RunInOneTimeForIgnoreableActions = null;
         var _loc20_:RunOneByOneIndeed = null;
         var _loc21_:uint = 0;
         var _loc24_:Parallelogram = null;
         var _loc25_:Parallelogram = null;
         var _loc26_:BaseActionForIgnoreAnimationToRole = null;
         var _loc27_:int = 0;
         var _loc28_:String = null;
         var _loc29_:BaseActionForPlayComplexAnimation = null;
         var _loc30_:BaseActionForShowSkillName = null;
         var _loc31_:RunInOneTimeForIgnoreableActions = null;
         var _loc32_:RunInOneTimeForIgnoreableActions = null;
         var _loc33_:int = 0;
         var _loc34_:BaseActionForModifyPlayer = null;
         var _loc35_:Array = null;
         var _loc36_:uint = 0;
         var _loc37_:int = 0;
         var _loc38_:int = 0;
         var _loc39_:int = 0;
         var _loc40_:BaseAction = null;
         var _loc41_:String = null;
         var _loc42_:String = null;
         var _loc43_:String = null;
         var _loc44_:BaseActionForRemoteMulityUnderAttackThenStand = null;
         var _loc45_:BaseActionForShowActionType = null;
         var _loc46_:Boolean = false;
         var _loc47_:BaseActionForHpChangeEvent = null;
         var _loc48_:BaseActionForPlayerDeadAnimation = null;
         var _loc49_:Point = null;
         var _loc50_:BaseActionForPlayKillBar = null;
         var _loc51_:BaseActionForShowMulityAttackTotalDamageAnimation = null;
         var _loc52_:int = 0;
         var _loc53_:BaseActionForModifyPlayer = null;
         var _loc3_:PlayerModel = PlayerListModel.instance.indexPlayer(param1.actorID);
         var _loc5_:Boolean = BattleConfiger.getInstance().isRageSkill(param1.skillID);
         var _loc6_:RunOneByOneIndeed = new RunOneByOneIndeed();
         var _loc8_:Boolean = Boolean(SkillAndBuffXMLManager.skillNeedRemove(param1.skillID));
         var _loc11_:PlayerModel = PlayerListModel.instance.indexPlayer(param1.actorID);
         var _loc12_:PlayerModel = PlayerListModel.instance.indexPlayer(param1.targetId);
         var _loc13_:BaseActionForModifyPlayer = new BaseActionForModifyPlayer(_loc11_.id,false);
         var _loc14_:BaseActionForModifyPlayer = new BaseActionForModifyPlayer(_loc11_.id,true,SourceManager.instance.warLayer);
         var _loc15_:String = SkillAndBuffXMLManager.indexSkillFireUpEffectName(param1.skillID);
         if(_loc15_ != null && _loc15_ != "" && SourceManager.instance.hasDefine(_loc15_))
         {
            _loc16_ = new RunInOneTimeForIgnoreableActions();
            _loc26_ = new BaseActionForIgnoreAnimationToRole(param1.actorID,_loc15_);
            _loc16_.pushOneCommand(_loc26_);
         }
         var _loc17_:RunInOneTime = new RunInOneTime();
         var _loc18_:RunInOneTime = new RunInOneTime();
         var _loc19_:RunInOneTime = new RunInOneTime();
         if(Boolean(param1.buffInfo) && param1.buffInfo.hasBuffInfo)
         {
            _loc20_ = BuffParse.getBuffCommand(param1.buffInfo,BattleConstNames.BUFF_BEFOR_ACTION,_loc11_.playerUI,1,_loc21_,_loc11_.postion.centerPoint.clone(),_loc11_.postion.needFlop);
            if(_loc20_ != null && _loc20_.actionNumer > 0)
            {
               _loc17_.pushOneCommand(_loc20_);
            }
            _loc20_ = null;
            _loc20_ = BuffParse.getBuffCommand(param1.buffInfo,BattleConstNames.BUFF_WHEN_ACTION,_loc11_.playerUI,1,_loc21_,_loc11_.postion.centerPoint.clone(),_loc11_.postion.needFlop);
            if(_loc20_ != null && _loc20_.actionNumer > 0)
            {
               _loc18_.pushOneCommand(_loc20_);
            }
            _loc20_ = null;
            _loc20_ = BuffParse.getBuffCommand(param1.buffInfo,BattleConstNames.BUFF_AFTER_ACTION,_loc11_.playerUI,1,_loc21_,_loc11_.postion.centerPoint.clone(),_loc11_.postion.needFlop);
            if(_loc20_ != null && _loc20_.actionNumer > 0)
            {
               _loc19_.pushOneCommand(_loc20_);
            }
         }
         var _loc22_:int = 0;
         var _loc23_:int = int(param2.beAttackList.length);
         if(Boolean(param2.beAttackList) && _loc23_ > 0)
         {
            _loc27_ = 0;
            while(_loc27_ < _loc23_)
            {
               _loc4_ = PlayerListModel.instance.indexPlayer(param2.beAttackList[_loc27_].uid);
               _loc22_ += param2.beAttackList[_loc27_].totalHurt;
               if(Boolean(param2.beAttackList[_loc27_].buffInfo) && param2.beAttackList[_loc27_].buffInfo.hasBuffInfo)
               {
                  _loc20_ = BuffParse.getBuffCommand(param2.beAttackList[_loc27_].buffInfo,BattleConstNames.BUFF_BEFOR_ACTION,_loc4_.playerUI,1,_loc21_,_loc4_.postion.centerPoint.clone(),_loc4_.postion.needFlop);
                  if(_loc20_ != null && _loc20_.actionNumer > 0)
                  {
                     _loc17_.pushOneCommand(_loc20_);
                  }
                  _loc20_ = null;
                  _loc20_ = BuffParse.getBuffCommand(param2.beAttackList[_loc27_].buffInfo,BattleConstNames.BUFF_WHEN_ACTION,_loc4_.playerUI,1,_loc21_,_loc4_.postion.centerPoint.clone(),_loc4_.postion.needFlop);
                  if(_loc20_ != null && _loc20_.actionNumer > 0)
                  {
                     _loc18_.pushOneCommand(_loc20_);
                  }
                  _loc20_ = null;
                  _loc20_ = BuffParse.getBuffCommand(param2.beAttackList[_loc27_].buffInfo,BattleConstNames.BUFF_AFTER_ACTION,_loc4_.playerUI,1,_loc21_,_loc4_.postion.centerPoint.clone(),_loc4_.postion.needFlop);
                  if(_loc20_ != null && _loc20_.actionNumer > 0)
                  {
                     _loc19_.pushOneCommand(_loc20_);
                  }
               }
               _loc27_++;
            }
            if(Boolean(_loc17_) && _loc17_.actionNumer == 0)
            {
               _loc17_ = null;
            }
            if(Boolean(_loc18_) && _loc18_.actionNumer == 0)
            {
               _loc18_ = null;
            }
            if(Boolean(_loc18_) && _loc19_.actionNumer == 0)
            {
               _loc19_ = null;
            }
         }
         if(Boolean(param2.beAttackList) && param2.beAttackList.length > 0)
         {
            _loc4_ = PlayerListModel.instance.indexPlayer(param2.beAttackList[0].uid);
         }
         _loc24_ = _loc3_.postion;
         if(_loc17_)
         {
            _loc6_.pushOneCommand(_loc17_);
         }
         if(_loc13_)
         {
            _loc6_.pushOneCommand(_loc13_);
         }
         if(Boolean(param2) && Boolean(param2.beAttackList) && param2.beAttackList.length >= 1)
         {
            _loc7_ = new MulityRemoteAttackRunner();
            if(_loc5_)
            {
               _loc28_ = SourceManager.instance.getRoleRageActionName(_loc3_.materialName);
            }
            else
            {
               _loc28_ = SourceManager.instance.getRoleActionName("attacks",_loc3_.materialName);
            }
            if(_loc24_)
            {
               _loc29_ = new BaseActionForPlayComplexAnimation(_loc28_,_loc24_,param1.actorID,param1.round);
            }
            else
            {
               _loc29_ = new BaseActionForPlayComplexAnimation(_loc28_,_loc25_,param1.actorID,param1.round);
            }
            if(Boolean(_loc11_.playerUI) && Boolean(_loc11_.playerUI.parent))
            {
               _loc29_.animationDeep = _loc11_.playerUI.parent.getChildIndex(_loc11_.playerUI);
            }
            _loc29_.deepFixContainer = _loc11_.playerUI;
            _loc7_.pushOneCommand(_loc29_);
            _loc30_ = new BaseActionForShowSkillName(SourceManager.instance.userInfoLayer,param1.skillID,param1.actorID);
            _loc6_.pushOneCommand(_loc30_);
            _loc31_ = new RunInOneTimeForIgnoreableActions();
            _loc32_ = new RunInOneTimeForIgnoreableActions();
            _loc33_ = 0;
            while(_loc33_ < _loc23_)
            {
               _loc4_ = PlayerListModel.instance.indexPlayer(param2.beAttackList[_loc33_].uid);
               _loc34_ = new BaseActionForModifyPlayer(param2.beAttackList[_loc33_].uid,false,SourceManager.instance.warLayer);
               _loc35_ = [];
               if(Boolean(param1) && param1.rage != 0)
               {
                  _loc35_.push({
                     "uid":param1.actorID,
                     "change":param1.rage
                  });
                  param1.resetRage();
               }
               if(Boolean(param2.beAttackList[_loc33_]) && param2.beAttackList[_loc33_].rage != 0)
               {
                  _loc35_.push({
                     "uid":param2.beAttackList[_loc33_].uid,
                     "change":param2.beAttackList[_loc33_].rage
                  });
                  param2.beAttackList[_loc33_].resetRage();
               }
               _loc7_.pushOneCommand(_loc34_);
               _loc36_ = _loc4_.id;
               _loc37_ = param2.beAttackList[_loc33_].normalDamage;
               _loc38_ = _loc29_.keyFrameNumber;
               _loc39_ = int(param2.beAttackList[_loc33_].actionType);
               _loc40_ = BaseDefenseParse.getRefectOfUnderAttackAction(_loc36_,_loc39_,true,param2.beAttackList[_loc33_].magicID);
               _loc41_ = SkillAndBuffXMLManager.indexSkillAttackName(param2.beAttackList[_loc33_].magicID);
               _loc42_ = SkillAndBuffXMLManager.indexSkillHitName(param2.beAttackList[_loc33_].magicID);
               _loc43_ = SkillAndBuffXMLManager.indexSkillUnderHitName(param2.beAttackList[_loc33_].magicID);
               _loc44_ = new BaseActionForRemoteMulityUnderAttackThenStand(param1.actorID,_loc36_,_loc37_,_loc38_,_loc40_,_loc39_,_loc43_,_loc42_,_loc41_,_loc35_,param1.skillID,param2.beAttackList[_loc33_]);
               if(param1.fatal)
               {
                  _loc44_.fatal = true;
               }
               if(Boolean(_loc4_) && _loc4_.currentHP > _loc37_)
               {
                  _loc44_.showDamageRealTime = true;
               }
               else
               {
                  _loc44_.showDamageRealTime = false;
                  _loc47_ = new BaseActionForHpChangeEvent(_loc4_.id,_loc37_);
                  _loc32_.pushOneCommand(_loc47_);
                  if(_loc4_)
                  {
                     _loc48_ = new BaseActionForPlayerDeadAnimation();
                     if(Boolean(_loc4_.playerUI) && Boolean(_loc4_.playerUI.parent))
                     {
                        _loc48_ = new BaseActionForPlayerDeadAnimation();
                        _loc48_.index = _loc4_.playerUI.parent.getChildIndex(_loc4_.playerUI);
                        _loc48_.container = _loc4_.playerUI.parent;
                        _loc48_.standImg = _loc4_.playerUI.standAnimation.getMCCurrentFrameBitmap();
                        _loc48_.reverse = _loc4_.teamid != 1;
                        _loc48_.mcPosition = _loc4_.playerUI.currentPosition;
                        _loc48_.uid = _loc4_.id;
                        _loc48_.standPosition = _loc4_.playerUI.standAnimation.currentBitmapPositon;
                        _loc32_.pushOneCommand(_loc48_);
                     }
                  }
               }
               _loc44_.randomPosition = _loc29_.keyFrameNumber >= 2;
               _loc44_.shakeEnable = _loc5_;
               _loc44_.deepFixTarget = _loc29_;
               _loc44_.upTarget = false;
               _loc44_.changeColorLastHit = _loc5_;
               _loc7_.pushOneCommand(_loc44_);
               _loc46_ = BattleConfiger.isReactionSkill(param1.skillID);
               if(param2.beAttackList[_loc33_].actionType > 1 || _loc46_)
               {
                  if(_loc46_)
                  {
                     _loc49_ = new Point(_loc3_.playerUI.x + _loc3_.playerUI.headPoint.x,_loc3_.playerUI.y + _loc3_.playerUI.headPoint.y - 10);
                     _loc45_ = new BaseActionForShowActionType(SourceManager.instance.magicLayer,999,_loc49_,param1.skillID);
                  }
                  else
                  {
                     _loc49_ = new Point(_loc4_.playerUI.x + _loc4_.playerUI.headPoint.x,_loc4_.playerUI.y + _loc4_.playerUI.headPoint.y - 10);
                     _loc45_ = new BaseActionForShowActionType(SourceManager.instance.magicLayer,_loc39_,_loc49_,param2.beAttackList[_loc33_].magicID);
                  }
                  _loc7_.pushOneCommand(_loc45_);
               }
               _loc33_++;
            }
         }
         if(BattleConfiger.getInstance().isRageSkill(param1.skillID))
         {
            if(SourceManager.instance.hasKillBanner(_loc11_.materialName))
            {
               _loc50_ = new BaseActionForPlayKillBar();
               _loc50_.defenseADT = param2;
               _loc50_.uid = param1.actorID;
               _loc6_.pushOneCommand(_loc50_);
            }
         }
         if(_loc7_)
         {
            if(_loc16_ != null)
            {
               _loc6_.pushOneCommand(_loc16_);
            }
            _loc6_.pushOneCommand(_loc7_);
            _loc51_ = new BaseActionForShowMulityAttackTotalDamageAnimation(_loc22_,param1.actorID);
            _loc31_.pushOneCommand(_loc51_);
            if(_loc32_)
            {
               _loc6_.pushOneCommand(_loc32_);
            }
            _loc52_ = 0;
            while(_loc52_ < _loc23_)
            {
               _loc53_ = new BaseActionForModifyPlayer(param2.beAttackList[_loc52_].uid,true,SourceManager.instance.warLayer);
               _loc6_.pushOneCommand(_loc53_);
               _loc52_++;
            }
         }
         if(_loc10_)
         {
            _loc6_.pushOneCommand(_loc10_);
         }
         if(Boolean(_loc31_) && _loc31_.actionNumer > 0)
         {
            _loc6_.pushOneCommand(_loc31_);
         }
         if(_loc14_)
         {
            _loc6_.pushOneCommand(_loc14_);
         }
         if(_loc18_)
         {
            _loc6_.pushOneCommand(_loc18_);
         }
         if(_loc19_)
         {
            _loc6_.pushOneCommand(_loc19_);
         }
         return _loc6_;
      }
      
      public static function getComplexSkillMulityRemoteActions(param1:AttackADT, param2:DefenseADTList, param3:uint) : RunOneByOneIndeed
      {
         var _loc12_:AttackADT = null;
         var _loc13_:IAction = null;
         var _loc14_:RunOneByOne = null;
         var _loc15_:IAction = null;
         var _loc16_:BaseActionForRageChange = null;
         var _loc4_:RunOneByOneIndeed = new RunOneByOneIndeed();
         var _loc5_:Vector.<AttackADT> = new Vector.<AttackADT>();
         var _loc6_:Vector.<DefenseADTList> = new Vector.<DefenseADTList>();
         _loc5_.push(param1);
         _loc6_.push(param2);
         var _loc7_:int = int(param2.subDenfseCommand.length);
         var _loc8_:int = 0;
         while(_loc8_ < _loc7_)
         {
            _loc12_ = new AttackADT();
            _loc12_.attackData = param2.subDenfseCommand[_loc8_].data;
            if(_loc12_.skillID != param3)
            {
               _loc5_.push(_loc12_);
               _loc6_.push(param2.subDenfseCommand[_loc8_]);
            }
            else
            {
               _loc5_.unshift(_loc12_);
               _loc6_.unshift(param2.subDenfseCommand[_loc8_]);
            }
            _loc8_++;
         }
         var _loc9_:PlayerModel = PlayerListModel.instance.indexPlayer(param1.actorID);
         var _loc10_:RunOneByOneIndeed = SpeacialSkillParser.getOneEffectAttackOneTargetMulityTimesRemoteActions(_loc5_[0],_loc6_[0]);
         _loc4_.pushOneCommand(_loc10_);
         _loc5_.shift();
         _loc6_.shift();
         var _loc11_:int = 0;
         while(_loc11_ < _loc5_.length)
         {
            _loc13_ = BuffParse.generateTypeAllBuffCommands(_loc5_[_loc11_],_loc6_[_loc11_],BattleConstNames.BUFF_BEFOR_ACTION);
            _loc4_.pushOneCommand(_loc13_);
            _loc14_ = new RunOneByOne();
            BaseDefenseParse.generateDefenseCommand(_loc5_[_loc11_],_loc6_[_loc11_],_loc14_);
            _loc4_.pushOneCommand(_loc14_);
            _loc15_ = BuffParse.generateTypeAllBuffCommands(_loc5_[_loc11_],_loc6_[_loc11_],BattleConstNames.BUFF_AFTER_ACTION);
            if(_loc15_ != null && Boolean(_loc15_ as AbActionRunner))
            {
               _loc4_.pushOneCommand(_loc15_);
            }
            if(Boolean(_loc5_[_loc11_]) && _loc5_[_loc11_].rage != 0)
            {
               _loc16_ = new BaseActionForRageChange();
               !_loc16_ && (_loc16_);
               _loc16_.pushRageData(_loc5_[_loc11_].actorID,_loc5_[_loc11_].rage);
               _loc5_[_loc11_].resetRage();
            }
            if(_loc16_)
            {
               _loc4_.pushOneCommand(_loc16_);
            }
            _loc11_++;
         }
         return _loc4_;
      }
      
      public static function getComplexSkillMulityActions(param1:AttackADT, param2:DefenseADTList, param3:uint) : RunOneByOneIndeed
      {
         var _loc12_:AttackADT = null;
         var _loc13_:IAction = null;
         var _loc14_:RunOneByOne = null;
         var _loc15_:IAction = null;
         var _loc16_:BaseActionForRageChange = null;
         var _loc4_:RunOneByOneIndeed = new RunOneByOneIndeed();
         var _loc5_:Vector.<AttackADT> = new Vector.<AttackADT>();
         var _loc6_:Vector.<DefenseADTList> = new Vector.<DefenseADTList>();
         _loc5_.push(param1);
         _loc6_.push(param2);
         var _loc7_:int = int(param2.subDenfseCommand.length);
         var _loc8_:int = 0;
         while(_loc8_ < _loc7_)
         {
            _loc12_ = new AttackADT();
            _loc12_.attackData = param2.subDenfseCommand[_loc8_].data;
            if(_loc12_.skillID != param3)
            {
               _loc5_.push(_loc12_);
               _loc6_.push(param2.subDenfseCommand[_loc8_]);
            }
            else
            {
               _loc5_.unshift(_loc12_);
               _loc6_.unshift(param2.subDenfseCommand[_loc8_]);
            }
            _loc8_++;
         }
         var _loc9_:PlayerModel = PlayerListModel.instance.indexPlayer(param1.actorID);
         var _loc10_:RunOneByOneIndeed = SpeacialSkillParser.getOneEffectAttackOneTargetMulityTimesActions(_loc5_[0],_loc6_[0]);
         _loc4_.pushOneCommand(_loc10_);
         _loc5_.shift();
         _loc6_.shift();
         var _loc11_:int = 0;
         while(_loc11_ < _loc5_.length)
         {
            _loc13_ = BuffParse.generateTypeAllBuffCommands(_loc5_[_loc11_],_loc6_[_loc11_],BattleConstNames.BUFF_BEFOR_ACTION);
            _loc4_.pushOneCommand(_loc13_);
            _loc14_ = new RunOneByOne();
            BaseDefenseParse.generateDefenseCommand(_loc5_[_loc11_],_loc6_[_loc11_],_loc14_);
            _loc4_.pushOneCommand(_loc14_);
            _loc15_ = BuffParse.generateTypeAllBuffCommands(_loc5_[_loc11_],_loc6_[_loc11_],BattleConstNames.BUFF_AFTER_ACTION);
            if(_loc15_ != null && Boolean(_loc15_ as AbActionRunner))
            {
               _loc4_.pushOneCommand(_loc15_);
            }
            if(Boolean(_loc5_[_loc11_]) && _loc5_[_loc11_].rage != 0)
            {
               _loc16_ = new BaseActionForRageChange();
               !_loc16_ && (_loc16_);
               _loc16_.pushRageData(_loc5_[_loc11_].actorID,_loc5_[_loc11_].rage);
               _loc5_[_loc11_].resetRage();
            }
            if(_loc16_)
            {
               _loc4_.pushOneCommand(_loc16_);
            }
            _loc11_++;
         }
         return _loc4_;
      }
      
      public static function getOneEffectAttackOneTargetMulityTimesActions(param1:AttackADT, param2:DefenseADTList) : RunOneByOneIndeed
      {
         var _loc4_:PlayerModel = null;
         var _loc7_:MulityAttackRunner = null;
         var _loc9_:BaseActionForPlayerMoveTo = null;
         var _loc10_:BaseActionForPlayerMoveBack = null;
         var _loc14_:RunInOneTimeForIgnoreableActions = null;
         var _loc20_:RunOneByOneIndeed = null;
         var _loc24_:Parallelogram = null;
         var _loc25_:Parallelogram = null;
         var _loc26_:BaseActionForIgnoreAnimationToRole = null;
         var _loc27_:int = 0;
         var _loc28_:uint = 0;
         var _loc29_:int = 0;
         var _loc30_:uint = 0;
         var _loc31_:Point = null;
         var _loc32_:Point = null;
         var _loc33_:Parallelogram = null;
         var _loc34_:String = null;
         var _loc35_:BaseActionForPlayComplexAnimation = null;
         var _loc36_:BaseActionForShowSkillName = null;
         var _loc37_:RunInOneTimeForIgnoreableActions = null;
         var _loc38_:RunInOneTimeForIgnoreableActions = null;
         var _loc39_:int = 0;
         var _loc40_:int = 0;
         var _loc41_:String = null;
         var _loc42_:Parallelogram = null;
         var _loc43_:BaseActionForPlayAnimation = null;
         var _loc44_:String = null;
         var _loc45_:BaseActionForPlayAnimation = null;
         var _loc46_:BaseActionForModifyPlayer = null;
         var _loc47_:Array = null;
         var _loc48_:uint = 0;
         var _loc49_:int = 0;
         var _loc50_:int = 0;
         var _loc51_:int = 0;
         var _loc52_:BaseAction = null;
         var _loc53_:String = null;
         var _loc54_:String = null;
         var _loc55_:String = null;
         var _loc56_:BaseActionForUnderAttackThenStand = null;
         var _loc57_:BaseActionForShowActionType = null;
         var _loc58_:Boolean = false;
         var _loc59_:BaseActionForHpChangeEvent = null;
         var _loc60_:BaseActionForPlayerDeadAnimation = null;
         var _loc61_:Point = null;
         var _loc62_:BaseActionForPlayKillBar = null;
         var _loc63_:int = 0;
         var _loc64_:BaseActionForShowMulityAttackTotalDamageAnimation = null;
         var _loc65_:BaseActionForModifyPlayer = null;
         var _loc3_:PlayerModel = PlayerListModel.instance.indexPlayer(param1.actorID);
         var _loc5_:Boolean = BattleConfiger.getInstance().isRageSkill(param1.skillID);
         var _loc6_:RunOneByOneIndeed = new RunOneByOneIndeed();
         var _loc8_:Boolean = Boolean(SkillAndBuffXMLManager.skillNeedRemove(param1.skillID));
         var _loc11_:PlayerModel = PlayerListModel.instance.indexPlayer(param1.actorID);
         var _loc12_:PlayerModel = PlayerListModel.instance.indexPlayer(param1.targetId);
         var _loc13_:String = SkillAndBuffXMLManager.indexSkillFireUpEffectName(param1.skillID);
         if(_loc13_ != null && _loc13_ != "" && SourceManager.instance.hasDefine(_loc13_))
         {
            _loc14_ = new RunInOneTimeForIgnoreableActions();
            _loc26_ = new BaseActionForIgnoreAnimationToRole(param1.actorID,_loc13_);
            _loc26_.autoFlop = false;
            _loc14_.pushOneCommand(_loc26_);
         }
         var _loc15_:BaseActionForModifyPlayer = new BaseActionForModifyPlayer(_loc11_.id,false);
         var _loc16_:BaseActionForModifyPlayer = new BaseActionForModifyPlayer(_loc11_.id,true,SourceManager.instance.warLayer);
         var _loc17_:RunInOneTime = new RunInOneTime();
         var _loc18_:RunInOneTime = new RunInOneTime();
         var _loc19_:RunInOneTime = new RunInOneTime();
         if(Boolean(param1.buffInfo) && param1.buffInfo.hasBuffInfo)
         {
            _loc20_ = BuffParse.getBuffCommand(param1.buffInfo,BattleConstNames.BUFF_BEFOR_ACTION,_loc11_.playerUI,1,_loc30_,_loc11_.postion.centerPoint.clone(),_loc11_.postion.needFlop);
            if(_loc20_ != null && _loc20_.actionNumer > 0)
            {
               _loc17_.pushOneCommand(_loc20_);
            }
            _loc20_ = null;
            _loc20_ = BuffParse.getBuffCommand(param1.buffInfo,BattleConstNames.BUFF_WHEN_ACTION,_loc11_.playerUI,1,_loc30_,_loc11_.postion.centerPoint.clone(),_loc11_.postion.needFlop);
            if(_loc20_ != null && _loc20_.actionNumer > 0)
            {
               _loc18_.pushOneCommand(_loc20_);
            }
            _loc20_ = null;
            _loc20_ = BuffParse.getBuffCommand(param1.buffInfo,BattleConstNames.BUFF_AFTER_ACTION,_loc11_.playerUI,1,_loc30_,_loc11_.postion.centerPoint.clone(),_loc11_.postion.needFlop);
            if(_loc20_ != null && _loc20_.actionNumer > 0)
            {
               _loc19_.pushOneCommand(_loc20_);
            }
         }
         var _loc21_:int = 0;
         var _loc22_:int = int(param2.beAttackList.length);
         if(Boolean(param2.beAttackList) && _loc22_ > 0)
         {
            _loc27_ = 0;
            while(_loc27_ < _loc22_)
            {
               _loc4_ = PlayerListModel.instance.indexPlayer(param2.beAttackList[_loc27_].uid);
               _loc21_ += param2.beAttackList[_loc27_].totalHurt;
               if(Boolean(param2.beAttackList[_loc27_].buffInfo) && param2.beAttackList[_loc27_].buffInfo.hasBuffInfo)
               {
                  _loc20_ = BuffParse.getBuffCommand(param2.beAttackList[_loc27_].buffInfo,BattleConstNames.BUFF_BEFOR_ACTION,_loc4_.playerUI,1,_loc30_,_loc4_.postion.centerPoint.clone(),_loc4_.postion.needFlop);
                  if(_loc20_ != null && _loc20_.actionNumer > 0)
                  {
                     _loc17_.pushOneCommand(_loc20_);
                  }
                  _loc20_ = null;
                  _loc20_ = BuffParse.getBuffCommand(param2.beAttackList[_loc27_].buffInfo,BattleConstNames.BUFF_WHEN_ACTION,_loc4_.playerUI,1,_loc30_,_loc4_.postion.centerPoint.clone(),_loc4_.postion.needFlop);
                  if(_loc20_ != null && _loc20_.actionNumer > 0)
                  {
                     _loc18_.pushOneCommand(_loc20_);
                  }
                  _loc20_ = null;
                  _loc20_ = BuffParse.getBuffCommand(param2.beAttackList[_loc27_].buffInfo,BattleConstNames.BUFF_AFTER_ACTION,_loc4_.playerUI,1,_loc30_,_loc4_.postion.centerPoint.clone(),_loc4_.postion.needFlop);
                  if(_loc20_ != null && _loc20_.actionNumer > 0)
                  {
                     _loc19_.pushOneCommand(_loc20_);
                  }
               }
               _loc27_++;
            }
         }
         if(Boolean(_loc17_) && _loc17_.actionNumer == 0)
         {
            _loc17_ = null;
         }
         if(Boolean(_loc18_) && _loc18_.actionNumer == 0)
         {
            _loc18_ = null;
         }
         if(Boolean(_loc19_) && _loc19_.actionNumer == 0)
         {
            _loc19_ = null;
         }
         if(Boolean(param2.beAttackList) && param2.beAttackList.length > 0)
         {
            _loc4_ = PlayerListModel.instance.indexPlayer(param2.beAttackList[0].uid);
         }
         else
         {
            _loc4_ = PlayerListModel.instance.indexPlayer(param1.targetId);
         }
         var _loc23_:Boolean = _loc3_.teamid == _loc4_.teamid ? true : false;
         if(_loc8_)
         {
            _loc28_ = uint(SkillAndBuffXMLManager.indexSkillActionPotion(param1.skillID));
            if(Boolean(param1.targetId) && Boolean(_loc4_))
            {
               _loc31_ = _loc4_.postion.attackerIndex;
            }
            else
            {
               _loc31_ = _loc4_[0].postion.attackerIndex;
            }
            _loc24_ = PlayerListModel.instance.grid.index(_loc31_.x,_loc31_.y);
            _loc32_ = _loc24_.centerPoint;
            if(!_loc4_)
            {
               _loc29_ = PlayerListModel.instance.getPlayerLineMaxDeep(_loc4_.postion.yIndex);
               _loc30_ = uint(_loc4_.postion.yIndex);
               _loc9_ = BaseAttackParse.getMoveToAction(_loc3_.id,_loc3_.postion,_loc24_,_loc30_);
               _loc10_ = BaseAttackParse.getMoveBackAction(_loc3_.id,_loc24_,_loc3_.postion,_loc30_);
            }
            if(_loc28_ == 3)
            {
               _loc25_ = PlayerListModel.instance.grid.centerPoint(_loc3_.postion);
               _loc29_ = PlayerListModel.instance.getPlayerLineMaxDeep(_loc25_.yIndex);
               _loc30_ = uint(_loc25_.yIndex);
               _loc32_ = _loc25_.centerPoint;
               if(_loc4_)
               {
                  _loc9_ = BaseAttackParse.getMoveToAction(_loc11_.id,_loc11_.postion,_loc25_,_loc30_);
                  _loc10_ = BaseAttackParse.getMoveBackAction(_loc11_.id,_loc25_,_loc11_.postion,_loc30_);
               }
            }
            else if(_loc28_ == 1)
            {
               if(_loc4_)
               {
                  _loc29_ = PlayerListModel.instance.getPlayerLineMaxDeep(_loc4_.postion.yIndex);
                  _loc30_ = uint(_loc4_.postion.yIndex);
                  _loc33_ = SourceManager.instance.grid.indexAttackPosition(_loc4_.postion);
                  _loc9_ = BaseAttackParse.getMoveToAction(_loc11_.id,_loc11_.postion,_loc24_,_loc30_);
                  _loc10_ = BaseAttackParse.getMoveBackAction(_loc11_.id,_loc24_,_loc3_.postion,_loc30_);
               }
            }
            else if(_loc28_ == 6 || _loc28_ == 7)
            {
               if(Boolean(_loc4_) && Boolean(_loc11_))
               {
                  _loc29_ = PlayerListModel.instance.getPlayerLineMaxDeep(_loc4_.postion.yIndex);
                  _loc30_ = uint(_loc4_.postion.yIndex);
                  _loc33_ = SourceManager.instance.grid.sameLineArmyFixed(_loc11_.postion,param1.underAttackers);
                  if(_loc33_)
                  {
                     _loc9_ = BaseAttackParse.getMoveToAction(_loc11_.id,_loc11_.postion,_loc33_,_loc30_);
                     _loc10_ = BaseAttackParse.getMoveBackAction(_loc11_.id,_loc33_,_loc3_.postion,_loc30_);
                     _loc25_ = _loc33_;
                  }
                  else
                  {
                     _loc9_ = BaseAttackParse.getMoveToAction(_loc11_.id,_loc11_.postion,_loc24_,_loc30_);
                     _loc10_ = BaseAttackParse.getMoveBackAction(_loc11_.id,_loc24_,_loc3_.postion,_loc30_);
                     _loc25_ = _loc3_.postion;
                  }
               }
            }
            else if(_loc28_ == 10)
            {
               if(_loc12_)
               {
                  _loc29_ = PlayerListModel.instance.getPlayerLineMaxDeep(_loc12_.postion.yIndex);
                  _loc30_ = uint(_loc4_.postion.yIndex);
                  _loc25_ = SourceManager.instance.grid.sameLineSelfFixed(_loc11_.postion,param1.underAttackers,1,_loc12_);
                  _loc9_ = BaseAttackParse.getMoveToAction(_loc11_.id,_loc11_.postion,_loc25_,_loc30_);
                  _loc10_ = BaseAttackParse.getMoveBackAction(_loc11_.id,_loc25_,_loc3_.postion,_loc30_);
               }
            }
         }
         else
         {
            _loc25_ = _loc3_.postion;
         }
         if(_loc17_)
         {
            _loc6_.pushOneCommand(_loc17_);
         }
         if(_loc15_)
         {
            _loc6_.pushOneCommand(_loc15_);
         }
         if(_loc9_)
         {
            if(Boolean(_loc12_ != null) && Boolean(_loc12_.playerUI) && Boolean(_loc12_.playerUI.parent))
            {
               _loc9_.animationDeep = _loc12_.playerUI.parent.getChildIndex(_loc12_.playerUI) + 1;
            }
            _loc6_.pushOneCommand(_loc9_);
         }
         if(_loc14_ != null)
         {
            _loc6_.pushOneCommand(_loc14_);
         }
         if(Boolean(param2) && Boolean(param2.beAttackList) && param2.beAttackList.length >= 1)
         {
            _loc7_ = new MulityAttackRunner();
            if(_loc5_)
            {
               _loc34_ = SourceManager.instance.getRoleRageActionName(_loc3_.materialName);
            }
            else
            {
               _loc34_ = SourceManager.instance.getRoleActionName("attacks",_loc3_.materialName);
            }
            if(_loc25_)
            {
               _loc35_ = new BaseActionForPlayComplexAnimation(_loc34_,_loc25_,param1.actorID,param1.round,_loc23_);
            }
            else
            {
               _loc35_ = new BaseActionForPlayComplexAnimation(_loc34_,_loc24_,param1.actorID,param1.round,_loc23_);
            }
            if(_loc8_)
            {
               if(Boolean(_loc12_.playerUI) && Boolean(_loc12_.playerUI.parent))
               {
                  _loc35_.animationDeep = _loc12_.playerUI.parent.getChildIndex(_loc12_.playerUI) + 1;
               }
            }
            else if(Boolean(_loc11_.playerUI) && Boolean(_loc11_.playerUI.parent))
            {
               _loc35_.animationDeep = _loc11_.playerUI.parent.getChildIndex(_loc11_.playerUI);
            }
            _loc35_.deepFixContainer = _loc11_.playerUI;
            _loc7_.pushOneCommand(_loc35_);
            _loc36_ = new BaseActionForShowSkillName(SourceManager.instance.userInfoLayer,param1.skillID,param1.actorID);
            _loc6_.pushOneCommand(_loc36_);
            _loc37_ = new RunInOneTimeForIgnoreableActions();
            _loc38_ = new RunInOneTimeForIgnoreableActions();
            _loc39_ = int(SkillAndBuffXMLManager.indexSkillMagicAttackType(param1.skillID));
            if(_loc39_ == 2)
            {
               _loc41_ = SkillAndBuffXMLManager.indexSkillAttackName(param1.skillID);
               _loc42_ = _loc12_.teamid == 1 ? SourceManager.instance.grid.teamACenterPoint : SourceManager.instance.grid.teamBCenterPoint;
               _loc43_ = new BaseActionForPlayAnimation(_loc41_,SourceManager.instance.magicLayer,_loc42_.centerPoint,_loc12_.teamid == 1);
               _loc7_.pushOneCommand(_loc43_);
               _loc44_ = SkillAndBuffXMLManager.indexSkillUnderHitName(param1.skillID);
               _loc45_ = new BaseActionForPlayAnimation(_loc44_,SourceManager.instance.underAnimationLayer,_loc42_.centerPoint,_loc12_.teamid == 1);
               _loc7_.pushOneCommand(_loc45_);
            }
            _loc40_ = 0;
            while(_loc40_ < _loc22_)
            {
               _loc4_ = PlayerListModel.instance.indexPlayer(param2.beAttackList[_loc40_].uid);
               _loc46_ = new BaseActionForModifyPlayer(param2.beAttackList[_loc40_].uid,false,SourceManager.instance.warLayer);
               _loc47_ = [];
               if(Boolean(param1) && param1.rage != 0)
               {
                  _loc47_.push({
                     "uid":param1.actorID,
                     "change":param1.rage
                  });
                  param1.resetRage();
               }
               if(Boolean(param2.beAttackList[_loc40_]) && param2.beAttackList[_loc40_].rage != 0)
               {
                  _loc47_.push({
                     "uid":param2.beAttackList[_loc40_].uid,
                     "change":param2.beAttackList[_loc40_].rage
                  });
                  param2.beAttackList[_loc40_].resetRage();
               }
               if(_loc4_.id != _loc3_.id)
               {
                  _loc7_.pushOneCommand(_loc46_);
               }
               _loc48_ = _loc4_.id;
               _loc49_ = param2.beAttackList[_loc40_].normalDamage;
               _loc50_ = _loc35_.keyFrameNumber;
               _loc51_ = int(param2.beAttackList[_loc40_].actionType);
               _loc52_ = BaseDefenseParse.getRefectOfUnderAttackAction(_loc48_,_loc51_,true,param2.beAttackList[_loc40_].magicID);
               _loc53_ = SkillAndBuffXMLManager.indexSkillAttackName(param2.beAttackList[_loc40_].magicID);
               _loc54_ = SkillAndBuffXMLManager.indexSkillHitName(param2.beAttackList[_loc40_].magicID);
               _loc55_ = SkillAndBuffXMLManager.indexSkillUnderHitName(param2.beAttackList[_loc40_].magicID);
               _loc23_ = _loc3_.teamid == _loc4_.teamid ? true : false;
               _loc56_ = new BaseActionForUnderAttackThenStand(_loc48_,_loc49_,_loc50_,_loc52_,_loc51_,_loc55_,_loc54_,_loc53_,_loc47_,_loc39_ != 2,_loc23_,param2.beAttackList[_loc40_]);
               if(param1.fatal)
               {
                  _loc56_.fatal = true;
                  _loc56_.attackerid = param1.actorID;
               }
               if(Boolean(_loc4_) && _loc4_.currentHP > _loc49_)
               {
                  _loc56_.showDamageRealTime = true;
               }
               else
               {
                  _loc56_.showDamageRealTime = false;
                  _loc59_ = new BaseActionForHpChangeEvent(_loc4_.id,_loc49_);
                  _loc38_.pushOneCommand(_loc59_);
                  if(_loc4_)
                  {
                     _loc60_ = new BaseActionForPlayerDeadAnimation();
                     if(Boolean(_loc4_.playerUI) && Boolean(_loc4_.playerUI.parent))
                     {
                        _loc60_ = new BaseActionForPlayerDeadAnimation();
                        _loc60_.index = _loc4_.playerUI.parent.getChildIndex(_loc4_.playerUI);
                        _loc60_.container = _loc4_.playerUI.parent;
                        _loc60_.standImg = _loc4_.playerUI.standAnimation.getMCCurrentFrameBitmap();
                        _loc60_.reverse = _loc4_.teamid != 1;
                        _loc60_.mcPosition = _loc4_.playerUI.currentPosition;
                        _loc60_.uid = _loc4_.id;
                        _loc60_.standPosition = _loc4_.playerUI.standAnimation.currentBitmapPositon;
                        _loc38_.pushOneCommand(_loc60_);
                     }
                  }
               }
               _loc56_.randomPosition = _loc35_.keyFrameNumber >= 2;
               _loc56_.shakeEnable = _loc5_;
               _loc56_.deepFixTarget = _loc35_;
               _loc56_.upTarget = false;
               _loc56_.changeColorLastHit = _loc5_;
               if(_loc4_.id != _loc3_.id)
               {
                  _loc7_.pushOneCommand(_loc56_);
               }
               _loc58_ = BattleConfiger.isReactionSkill(param1.skillID);
               if(param2.beAttackList[_loc40_].actionType > 1 || _loc58_)
               {
                  if(_loc58_)
                  {
                     _loc61_ = new Point(_loc3_.playerUI.x + _loc3_.playerUI.headPoint.x,_loc3_.playerUI.y + _loc3_.playerUI.headPoint.y - 10);
                     _loc57_ = new BaseActionForShowActionType(SourceManager.instance.magicLayer,999,_loc61_,param1.skillID);
                  }
                  else
                  {
                     _loc61_ = new Point(_loc4_.playerUI.x + _loc4_.playerUI.headPoint.x,_loc4_.playerUI.y + _loc4_.playerUI.headPoint.y - 10);
                     _loc57_ = new BaseActionForShowActionType(SourceManager.instance.magicLayer,_loc51_,_loc61_,param2.beAttackList[_loc40_].magicID);
                  }
                  _loc7_.pushOneCommand(_loc57_);
               }
               _loc40_++;
            }
         }
         if(BattleConfiger.getInstance().isRageSkill(param1.skillID))
         {
            if(SourceManager.instance.hasKillBanner(_loc11_.materialName))
            {
               _loc62_ = new BaseActionForPlayKillBar();
               _loc62_.defenseADT = param2;
               _loc62_.uid = param1.actorID;
               _loc6_.pushOneCommand(_loc62_);
            }
         }
         if(_loc7_)
         {
            _loc6_.pushOneCommand(_loc7_);
            if(_loc21_ > 0)
            {
               _loc64_ = new BaseActionForShowMulityAttackTotalDamageAnimation(_loc21_,param1.actorID);
               _loc37_.pushOneCommand(_loc64_);
            }
            if(_loc38_)
            {
               _loc6_.pushOneCommand(_loc38_);
            }
            _loc63_ = 0;
            while(_loc63_ < _loc22_)
            {
               _loc65_ = new BaseActionForModifyPlayer(param2.beAttackList[_loc63_].uid,true,SourceManager.instance.warLayer);
               _loc6_.pushOneCommand(_loc65_);
               _loc63_++;
            }
         }
         if(_loc10_)
         {
            _loc6_.pushOneCommand(_loc10_);
         }
         if(Boolean(_loc37_) && _loc37_.actionNumer > 0)
         {
            _loc6_.pushOneCommand(_loc37_);
         }
         if(_loc16_)
         {
            _loc6_.pushOneCommand(_loc16_);
         }
         if(_loc18_)
         {
            _loc6_.pushOneCommand(_loc18_);
         }
         if(_loc19_)
         {
            _loc6_.pushOneCommand(_loc19_);
         }
         return _loc6_;
      }
      
      public static function getMoveAction(param1:uint, param2:PlayerModel, param3:PlayerModel, param4:Boolean, param5:Array) : IAction
      {
         var _loc6_:IAction = null;
         var _loc8_:uint = 0;
         var _loc9_:int = 0;
         var _loc10_:uint = 0;
         var _loc11_:Parallelogram = null;
         var _loc12_:Parallelogram = null;
         var _loc13_:Point = null;
         var _loc14_:Point = null;
         var _loc15_:Parallelogram = null;
         var _loc7_:Boolean = Boolean(SkillAndBuffXMLManager.skillNeedRemove(param1));
         if(_loc7_)
         {
            _loc8_ = uint(SkillAndBuffXMLManager.indexSkillActionPotion(param1));
            if(param3)
            {
               _loc13_ = param3.postion.attackerIndex;
            }
            else
            {
               _loc13_ = param3.postion.attackerIndex;
            }
            _loc12_ = PlayerListModel.instance.grid.index(_loc13_.x,_loc13_.y);
            _loc14_ = _loc12_.centerPoint;
            if(!param3)
            {
               _loc9_ = PlayerListModel.instance.getPlayerLineMaxDeep(param3.postion.yIndex);
               _loc10_ = uint(param3.postion.yIndex);
               if(param4)
               {
                  _loc6_ = BaseAttackParse.getMoveBackAction(param2.id,_loc12_,param2.postion,_loc10_) as IAction;
               }
               else
               {
                  _loc6_ = BaseAttackParse.getMoveToAction(param2.id,param2.postion,_loc12_,_loc10_) as IAction;
               }
            }
            if(_loc8_ == BattleConstNames.FIX_RANGE || _loc8_ == BattleConstNames.REMOTE_FIX)
            {
               _loc11_ = PlayerListModel.instance.grid.centerPoint(param2.postion);
               _loc9_ = PlayerListModel.instance.getPlayerLineMaxDeep(_loc11_.yIndex);
               _loc10_ = uint(_loc11_.yIndex);
               _loc14_ = _loc11_.centerPoint;
               if(param3)
               {
                  if(param4)
                  {
                     _loc6_ = BaseAttackParse.getMoveBackAction(param2.id,_loc11_,param2.postion,_loc10_) as IAction;
                  }
                  else
                  {
                     _loc6_ = BaseAttackParse.getMoveToAction(param2.id,param2.postion,_loc11_,_loc10_) as IAction;
                  }
               }
            }
            else if(_loc8_ == 1)
            {
               if(param3)
               {
                  _loc9_ = PlayerListModel.instance.getPlayerLineMaxDeep(param3.postion.yIndex);
                  _loc10_ = uint(param3.postion.yIndex);
                  _loc15_ = SourceManager.instance.grid.indexAttackPosition(param3.postion);
                  if(param4)
                  {
                     _loc6_ = BaseAttackParse.getMoveBackAction(param2.id,_loc12_,param2.postion,_loc10_) as IAction;
                  }
                  else
                  {
                     _loc6_ = BaseAttackParse.getMoveToAction(param2.id,param2.postion,_loc12_,_loc10_) as IAction;
                  }
               }
            }
            else if(_loc8_ == BattleConstNames.SAME_LINE_SELF_FIX || _loc8_ == BattleConstNames.SAME_LINE_ARMY_FIX)
            {
               if(param3)
               {
                  if(_loc8_ == BattleConstNames.SAME_LINE_SELF_FIX)
                  {
                     _loc11_ = PlayerListModel.instance.grid.sameLineSelfFixed(param2.postion,param5,2);
                  }
                  else
                  {
                     _loc11_ = PlayerListModel.instance.grid.sameLineArmyFixed(param2.postion,param5);
                  }
               }
               _loc9_ = PlayerListModel.instance.getPlayerLineMaxDeep(_loc11_.yIndex);
               _loc10_ = uint(_loc11_.yIndex);
               _loc14_ = _loc11_.centerPoint;
               if(param3)
               {
                  if(param4)
                  {
                     _loc6_ = BaseAttackParse.getMoveBackAction(param2.id,_loc12_,param2.postion,_loc10_) as IAction;
                  }
                  else
                  {
                     _loc6_ = BaseAttackParse.getMoveToAction(param2.id,param2.postion,_loc12_,_loc10_) as IAction;
                  }
               }
            }
         }
         return _loc6_;
      }
      
      protected function getBuffAction(param1:uint) : Vector.<IAction>
      {
         return null;
      }
   }
}

