package controler.parser
{
   import battleConfig.BattleConfiger;
   import controler.BattleConstNames;
   import controler.animation.ADT.AttackADT;
   import controler.animation.ADT.DefenseADTList;
   import controler.animation.baseAction.BaseActionForAttackAction;
   import controler.animation.baseAction.BaseActionForIgnoreAnimationToRole;
   import controler.animation.baseAction.BaseActionForModifyPlayer;
   import controler.animation.baseAction.BaseActionForPlayAnimation;
   import controler.animation.baseAction.BaseActionForPlayKillBar;
   import controler.animation.baseAction.BaseActionForPlayerMoveBack;
   import controler.animation.baseAction.BaseActionForPlayerMoveTo;
   import controler.animation.baseAction.BaseActionForRageChange;
   import controler.animation.baseAction.BaseActionForShowActionType;
   import controler.animation.baseAction.BaseActionForShowSkillName;
   import controler.animation.baseAction.BaseActionForShowStand;
   import controler.animation.baseAction.IAction;
   import controler.animation.control.AbActionRunner;
   import controler.animation.control.RunInOneTimeForIgnoreableActions;
   import controler.animation.control.RunOneByOne;
   import controler.animation.control.RunOneByOneByWatchEnd;
   import controler.animation.control.RunOneByOneDispatchWatcherPrEnd;
   import controler.animation.control.RunOneByOneDoubleDispatchForFirst;
   import controler.animation.control.RunOneByOneIndeed;
   import display.grid.Parallelogram;
   import flash.geom.Point;
   import game.data.skill.SkillAndBuffXMLManager;
   import model.PlayerListModel;
   import model.PlayerModel;
   import sourceManager.SourceManager;
   
   public class BaseAttackParse
   {
      
      public function BaseAttackParse()
      {
         super();
      }
      
      public static function generateAttackMoveActionData(param1:AttackADT, param2:DefenseADTList) : MovePostionData
      {
         var _loc4_:Point = null;
         var _loc5_:Point = null;
         var _loc9_:uint = 0;
         var _loc10_:uint = 0;
         var _loc11_:uint = 0;
         var _loc12_:int = 0;
         var _loc13_:BaseActionForPlayerMoveBack = null;
         var _loc14_:PlayerModel = null;
         var _loc15_:uint = 0;
         var _loc16_:Parallelogram = null;
         var _loc17_:Parallelogram = null;
         var _loc18_:uint = 0;
         var _loc19_:PlayerModel = null;
         var _loc20_:int = 0;
         var _loc21_:Parallelogram = null;
         var _loc3_:PlayerModel = PlayerListModel.instance.indexPlayer(param1.actorID);
         var _loc6_:PlayerModel = PlayerListModel.instance.indexPlayer(param1.targetId);
         var _loc7_:Vector.<PlayerModel> = new Vector.<PlayerModel>();
         var _loc8_:MovePostionData = new MovePostionData();
         if(Boolean(_loc3_) && param1.hasSkill)
         {
            if(param1.underAttackers)
            {
               _loc9_ = param1.underAttackers.length;
            }
            _loc10_ = 0;
            while(_loc10_ < _loc9_)
            {
               _loc18_ = uint(param1.underAttackers[_loc10_].defender);
               _loc19_ = PlayerListModel.instance.indexPlayer(_loc18_);
               _loc7_.push(_loc19_);
               _loc10_++;
            }
            _loc14_ = PlayerListModel.instance.indexPlayer(param1.targetId);
            _loc15_ = uint(SkillAndBuffXMLManager.indexSkillActionPotion(param1.skillID));
            if(Boolean(param1.targetId) && Boolean(_loc14_))
            {
               _loc5_ = _loc14_.postion.attackerIndex;
            }
            else
            {
               _loc5_ = _loc7_[0].postion.attackerIndex;
            }
            _loc17_ = PlayerListModel.instance.grid.index(_loc5_.x,_loc5_.y);
            _loc4_ = _loc17_.centerPoint;
            if(!_loc14_)
            {
               _loc12_ = PlayerListModel.instance.getPlayerLineMaxDeep(_loc7_[0].postion.yIndex);
               _loc11_ = uint(_loc7_[0].postion.yIndex);
               _loc8_.moveToStart = _loc3_.postion;
               _loc8_.moveToEnd = _loc7_[0].postion;
               _loc8_.moveToYIndex = _loc11_;
               _loc8_.moveBackStart = _loc7_[0].postion;
               _loc8_.moveBackEnd = _loc3_.postion;
               _loc8_.moveBackYIndex = _loc11_;
            }
            if(_loc15_ == BattleConstNames.FIX_RANGE || _loc15_ == BattleConstNames.REMOTE_FIX)
            {
               _loc16_ = PlayerListModel.instance.grid.centerPoint(_loc3_.postion);
               _loc12_ = PlayerListModel.instance.getPlayerLineMaxDeep(_loc16_.yIndex);
               _loc11_ = uint(_loc16_.yIndex);
               _loc4_ = _loc16_.centerPoint;
               if(_loc14_)
               {
                  _loc8_.moveToStart = _loc3_.postion;
                  _loc8_.moveToEnd = _loc16_;
                  _loc8_.moveToYIndex = _loc11_;
                  _loc8_.moveBackStart = _loc16_;
                  _loc8_.moveBackEnd = _loc3_.postion;
                  _loc8_.moveBackYIndex = _loc11_;
               }
            }
            else if(_loc15_ == BattleConstNames.SAME_LINE_SELF_FIX || _loc15_ == BattleConstNames.SAME_LINE_ARMY_FIX)
            {
               _loc20_ = getMoveFix(_loc15_);
               if(_loc14_)
               {
                  if(_loc15_ == BattleConstNames.SAME_LINE_SELF_FIX)
                  {
                     _loc16_ = PlayerListModel.instance.grid.sameLineSelfFixed(_loc3_.postion,param1.underAttackers,_loc20_,_loc6_);
                  }
                  else
                  {
                     _loc16_ = PlayerListModel.instance.grid.sameLineArmyFixed(_loc3_.postion,param1.underAttackers);
                  }
               }
               else if(_loc15_ == BattleConstNames.SAME_LINE_SELF_FIX)
               {
                  _loc16_ = PlayerListModel.instance.grid.sameLineSelfFixed(_loc3_.postion,param1.underAttackers,_loc20_);
               }
               else
               {
                  _loc16_ = PlayerListModel.instance.grid.sameLineArmyFixed(_loc3_.postion,param1.underAttackers);
               }
               _loc12_ = PlayerListModel.instance.getPlayerLineMaxDeep(_loc16_.yIndex);
               _loc11_ = uint(_loc16_.yIndex);
               _loc4_ = _loc16_.centerPoint;
               if(_loc14_)
               {
                  _loc8_.moveToStart = _loc3_.postion;
                  _loc8_.moveToEnd = _loc16_;
                  _loc8_.moveToYIndex = _loc11_;
                  _loc8_.moveBackStart = _loc16_;
                  _loc8_.moveBackEnd = _loc3_.postion;
                  _loc8_.moveBackYIndex = _loc11_;
               }
            }
            else if(_loc15_ == BattleConstNames.SKILL_ATTACK_CLOSE)
            {
               if(_loc14_)
               {
                  _loc12_ = PlayerListModel.instance.getPlayerLineMaxDeep(_loc14_.postion.yIndex);
                  _loc11_ = uint(_loc14_.postion.yIndex);
                  _loc21_ = SourceManager.instance.grid.indexAttackPosition(_loc14_.postion);
                  _loc8_.moveToStart = _loc3_.postion;
                  _loc8_.moveToEnd = _loc21_;
                  _loc8_.moveToYIndex = _loc11_;
                  _loc8_.moveBackStart = _loc21_;
                  _loc8_.moveBackEnd = _loc3_.postion;
                  _loc8_.moveBackYIndex = _loc11_;
               }
            }
         }
         return _loc8_;
      }
      
      public static function getMoveFix(param1:uint) : int
      {
         var _loc2_:int = 1;
         if(param1 == BattleConstNames.SAME_LINE_SELF_FIX)
         {
            _loc2_ = 2;
         }
         return _loc2_;
      }
      
      public static function generateAttackCommand(param1:AttackADT, param2:AbActionRunner, param3:IAction = null, param4:DefenseADTList = null) : IAction
      {
         var _loc7_:Point = null;
         var _loc8_:RunOneByOneIndeed = null;
         var _loc9_:RunOneByOneIndeed = null;
         var _loc11_:String = null;
         var _loc12_:uint = 0;
         var _loc13_:uint = 0;
         var _loc14_:uint = 0;
         var _loc15_:BaseActionForModifyPlayer = null;
         var _loc16_:Boolean = false;
         var _loc17_:int = 0;
         var _loc18_:BaseActionForPlayerMoveTo = null;
         var _loc19_:Point = null;
         var _loc20_:BaseActionForPlayerMoveBack = null;
         var _loc21_:PlayerModel = null;
         var _loc22_:RunInOneTimeForIgnoreableActions = null;
         var _loc23_:BaseActionForShowActionType = null;
         var _loc24_:Boolean = false;
         var _loc25_:BaseActionForShowSkillName = null;
         var _loc26_:BaseActionForAttackAction = null;
         var _loc27_:String = null;
         var _loc28_:PlayerModel = null;
         var _loc29_:BaseActionForRageChange = null;
         var _loc30_:RunOneByOneIndeed = null;
         var _loc31_:BaseActionForModifyPlayer = null;
         var _loc32_:RunOneByOne = null;
         var _loc33_:uint = 0;
         var _loc34_:PlayerModel = null;
         var _loc35_:uint = 0;
         var _loc36_:Parallelogram = null;
         var _loc37_:MovePostionData = null;
         var _loc38_:BaseActionForIgnoreAnimationToRole = null;
         var _loc39_:BaseActionForPlayAnimation = null;
         var _loc40_:BaseActionForPlayKillBar = null;
         var _loc41_:RunOneByOneDoubleDispatchForFirst = null;
         var _loc42_:RunOneByOneByWatchEnd = null;
         var _loc43_:RunOneByOneDoubleDispatchForFirst = null;
         var _loc44_:BaseActionForShowStand = null;
         var _loc45_:RunOneByOne = null;
         var _loc46_:RunOneByOneIndeed = null;
         var _loc5_:PlayerModel = PlayerListModel.instance.indexPlayer(param1.actorID);
         var _loc6_:RunOneByOneDispatchWatcherPrEnd = new RunOneByOneDispatchWatcherPrEnd();
         param2.pushOneCommand(_loc6_);
         if(param1.buffInfo.hasBuffInfo)
         {
            _loc9_ = BuffParse.getBuffCommand(param1.buffInfo,BattleConstNames.BUFF_WHEN_ACTION,_loc5_.playerUI,_loc17_,_loc14_,_loc7_,_loc5_.postion.needFlop);
         }
         var _loc10_:Vector.<PlayerModel> = new Vector.<PlayerModel>();
         if(Boolean(_loc5_) && param1.hasSkill)
         {
            _loc11_ = SkillAndBuffXMLManager.indexSkillFireUpEffectName(param1.skillID);
            if(param1.underAttackers)
            {
               _loc12_ = param1.underAttackers.length;
            }
            _loc13_ = 0;
            while(_loc13_ < _loc12_)
            {
               _loc33_ = uint(param1.underAttackers[_loc13_].defender);
               _loc34_ = PlayerListModel.instance.indexPlayer(_loc33_);
               _loc10_.push(_loc34_);
               _loc13_++;
            }
            _loc15_ = new BaseActionForModifyPlayer(_loc5_.id,false);
            _loc16_ = Boolean(SkillAndBuffXMLManager.skillNeedRemove(param1.skillID)) && _loc12_ > 0;
            _loc21_ = PlayerListModel.instance.indexPlayer(param1.targetId);
            if(!_loc16_)
            {
               _loc17_ = PlayerListModel.instance.getPlayerLineMaxDeep(_loc5_.postion.yIndex);
               _loc14_ = uint(_loc5_.postion.yIndex);
               _loc7_ = _loc5_.postion.centerPoint.clone();
            }
            else
            {
               _loc35_ = uint(SkillAndBuffXMLManager.indexSkillActionPotion(param1.skillID));
               _loc37_ = generateAttackMoveActionData(param1,param4);
               _loc18_ = BaseAttackParse.getMoveToAction(_loc5_.id,_loc37_.moveToStart,_loc37_.moveToEnd,_loc37_.moveToYIndex);
               _loc20_ = BaseAttackParse.getMoveBackAction(_loc5_.id,_loc37_.moveBackStart,_loc37_.moveBackEnd,_loc37_.moveBackYIndex);
               if(_loc18_ != null)
               {
                  if(Boolean(_loc21_ != null) && Boolean(_loc21_.playerUI) && Boolean(_loc21_.playerUI.parent))
                  {
                     _loc18_.animationDeep = _loc21_.playerUI.parent.getChildIndex(_loc21_.playerUI) + 1;
                  }
               }
               _loc7_ = _loc37_.moveToEnd.centerPoint;
            }
            if(_loc11_ != null && _loc11_ != "" && SourceManager.instance.hasDefine(_loc11_) && Boolean(param1))
            {
               _loc22_ = new RunInOneTimeForIgnoreableActions();
               _loc38_ = new BaseActionForIgnoreAnimationToRole(param1.actorID,_loc11_);
               _loc22_.pushOneCommand(_loc38_);
            }
            _loc24_ = BattleConfiger.isReactionSkill(param1.skillID);
            if(param1.fatal || _loc24_)
            {
               if(param1.fatal)
               {
                  _loc23_ = new BaseActionForShowActionType(SourceManager.instance.warLayer,3,_loc7_.add(new Point(0,_loc5_.playerUI.headPoint.y - 10)),param1.skillID);
               }
               else
               {
                  _loc23_ = new BaseActionForShowActionType(SourceManager.instance.warLayer,999,_loc7_.add(new Point(0,_loc5_.playerUI.headPoint.y - 10)),param1.skillID);
               }
               _loc23_.deepStart = _loc17_;
               _loc23_.yIndex = _loc14_;
            }
            _loc25_ = new BaseActionForShowSkillName(SourceManager.instance.userInfoLayer,param1.skillID,param1.actorID);
            _loc25_.deepStart = _loc17_;
            _loc25_.yIndex = _loc14_;
            _loc27_ = "attacks";
            if(BattleConfiger.getInstance().isRageSkill(param1.skillID))
            {
               _loc27_ = "rageSkill";
            }
            _loc28_ = PlayerListModel.instance.indexPlayer(param4.skillStartTargetID);
            if(Boolean(_loc10_ && _loc10_.length > 0 && _loc16_ && _loc28_) && Boolean(_loc28_.playerUI != null) && _loc28_.playerUI.parent != null)
            {
               _loc26_ = new BaseActionForAttackAction(param1.skillID,_loc27_,SourceManager.instance.warLayer,_loc7_,_loc5_.postion.needFlop,false,1,_loc5_.playerUI,0,_loc10_[0]);
               _loc26_.animationDeep = _loc28_.playerUI.parent.getChildIndex(_loc28_.playerUI) + 1;
            }
            else if(_loc5_.playerUI != null && _loc5_.playerUI.parent != null)
            {
               _loc26_ = new BaseActionForAttackAction(param1.skillID,_loc27_,SourceManager.instance.warLayer,_loc7_,_loc5_.postion.needFlop,false,1,_loc5_.playerUI);
               _loc26_.animationDeep = _loc5_.playerUI.parent.getChildIndex(_loc5_.playerUI);
            }
            else
            {
               _loc26_ = new BaseActionForAttackAction(param1.skillID,_loc27_,SourceManager.instance.warLayer,_loc7_,_loc5_.postion.needFlop,false,1,_loc5_.playerUI);
               _loc26_.animationDeep = SourceManager.instance.warLayer.numChildren;
            }
            _loc26_.attackerid = param1.actorID;
            _loc26_.deepStart = _loc17_ + 1;
            _loc26_.yIndex = _loc14_;
            if(Boolean(param1) && param1.rage != 0)
            {
               _loc29_ = new BaseActionForRageChange();
               !_loc29_ && (_loc29_);
               _loc29_.pushRageData(param1.actorID,param1.rage);
               param1.resetRage();
            }
            if(_loc29_)
            {
               _loc6_.pushOneCommand(_loc29_);
            }
            if(BattleConfiger.getInstance().isRageSkill(param1.skillID))
            {
               if(SourceManager.instance.hasKillBanner(_loc5_.materialName))
               {
                  _loc40_ = new BaseActionForPlayKillBar();
                  _loc40_.defenseADT = param4;
                  _loc40_.uid = param1.actorID;
                  _loc6_.pushOneCommand(_loc40_);
               }
            }
            _loc30_ = new RunOneByOneIndeed();
            if(_loc16_ && Boolean(_loc20_))
            {
               _loc30_.pushOneCommand(_loc20_);
            }
            _loc31_ = new BaseActionForModifyPlayer(_loc5_.id,true,SourceManager.instance.warLayer);
            _loc30_.pushOneCommand(_loc31_);
            if(_loc8_)
            {
               _loc6_.pushOneCommand(_loc8_);
            }
            _loc6_.pushOneCommand(_loc15_);
            if(_loc16_ && Boolean(_loc18_))
            {
               _loc6_.pushOneCommand(_loc18_);
            }
            if(_loc22_ != null)
            {
               _loc6_.pushOneCommand(_loc22_);
            }
            if(_loc25_)
            {
               _loc32_ = new RunOneByOne();
               _loc32_.pushOneCommand(_loc25_);
               _loc6_.pushOneCommand(_loc32_);
            }
            if(!param3)
            {
               if(_loc23_)
               {
                  _loc41_ = new RunOneByOneDoubleDispatchForFirst();
                  _loc41_.pushOneCommand(_loc26_);
                  _loc41_.pushOneCommand(_loc23_);
                  _loc41_.watcher = _loc26_ as IAction;
                  _loc6_.pushOneCommand(_loc41_);
                  _loc6_.watcher = _loc41_;
               }
               else
               {
                  _loc6_.pushOneCommand(_loc26_);
                  _loc6_.watcher = _loc26_;
               }
               if(Boolean(_loc9_) && _loc9_.actionNumer > 0)
               {
                  _loc6_.pushOneCommand(_loc9_);
               }
               if(_loc30_)
               {
                  _loc6_.pushOneCommand(_loc30_);
               }
            }
            else
            {
               _loc42_ = new RunOneByOneByWatchEnd();
               _loc43_ = new RunOneByOneDoubleDispatchForFirst();
               _loc44_ = new BaseActionForShowStand("stand",_loc7_,param1.actorID);
               _loc44_.upTarget = false;
               _loc44_.yIndex = _loc14_;
               _loc45_ = new RunOneByOne();
               _loc46_ = new RunOneByOneIndeed();
               if(_loc23_)
               {
                  _loc45_.pushOneCommand(_loc23_);
                  _loc45_.pushOneCommand(_loc26_);
                  _loc45_.pushOneCommand(_loc44_);
                  _loc42_.pushOneCommand(_loc45_);
                  _loc42_.pushOneCommand(param3);
                  _loc42_.watcher = param3;
                  _loc46_.pushOneCommand(_loc42_);
                  if(Boolean(_loc9_) && _loc9_.actionNumer > 0)
                  {
                     _loc46_.pushOneCommand(_loc9_);
                  }
                  if(_loc30_)
                  {
                     _loc46_.pushOneCommand(_loc30_);
                  }
                  _loc6_.pushOneCommand(_loc46_);
               }
               else
               {
                  _loc45_.pushOneCommand(_loc26_);
                  _loc45_.pushOneCommand(_loc44_);
                  _loc42_.pushOneCommand(_loc45_);
                  _loc42_.pushOneCommand(param3);
                  _loc42_.watcher = param3;
                  _loc46_.pushOneCommand(_loc42_);
                  if(Boolean(_loc9_) && _loc9_.actionNumer > 0)
                  {
                     _loc46_.pushOneCommand(_loc9_);
                  }
                  if(_loc30_)
                  {
                     _loc46_.pushOneCommand(_loc30_);
                  }
                  _loc6_.pushOneCommand(_loc46_);
               }
            }
         }
         return _loc6_;
      }
      
      public static function getMoveToAction(param1:uint, param2:Parallelogram, param3:Parallelogram, param4:int) : BaseActionForPlayerMoveTo
      {
         var _loc5_:BaseActionForPlayerMoveTo = new BaseActionForPlayerMoveTo(param1,param2,param3);
         _loc5_.yIndex = param4;
         return _loc5_;
      }
      
      public static function getMoveBackAction(param1:uint, param2:Parallelogram, param3:Parallelogram, param4:int) : BaseActionForPlayerMoveBack
      {
         var _loc5_:BaseActionForPlayerMoveBack = new BaseActionForPlayerMoveBack(param1,param2,param3);
         _loc5_.yIndex = param4;
         return _loc5_;
      }
   }
}

