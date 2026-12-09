package controler.parser
{
   import battleConfig.BattleConfiger;
   import controler.BattleConstNames;
   import controler.animation.ADT.AttackADT;
   import controler.animation.ADT.DefenseADT;
   import controler.animation.ADT.DefenseADTList;
   import controler.animation.baseAction.BaseAction;
   import controler.animation.baseAction.BaseActionForModifyPlayer;
   import controler.animation.baseAction.BaseActionForPlayAnimation;
   import controler.animation.baseAction.BaseActionForPlayAnimationRelateToRolePotion;
   import controler.animation.baseAction.BaseActionForPlayerBlock;
   import controler.animation.baseAction.BaseActionForPlayerUnderAttack;
   import controler.animation.baseAction.BaseActionForRageChange;
   import controler.animation.baseAction.BaseActionForRemoteAttack;
   import controler.animation.baseAction.BaseActionForRoleAnimation;
   import controler.animation.baseAction.BaseActionForShowActionType;
   import controler.animation.baseAction.BaseActionForShowHpChangeAnimation;
   import controler.animation.baseAction.BaseActionForShowMulityHurtNumber;
   import controler.animation.baseAction.IAction;
   import controler.animation.control.AbActionRunner;
   import controler.animation.control.RunInOneTime;
   import controler.animation.control.RunOneByOneDispatchWatcherPrEnd;
   import controler.animation.control.RunOneByOneStrick;
   import controler.parser.skill.BattleSkillPlayOrderParser;
   import display.grid.Parallelogram;
   import flash.geom.Point;
   import game.data.skill.SkillAndBuffXMLManager;
   import model.PlayerListModel;
   import model.PlayerModel;
   import sourceManager.SourceManager;
   
   public class BaseDefenseParse
   {
      
      public function BaseDefenseParse()
      {
         super();
      }
      
      public static function getSkillAnimationPart(param1:DefenseADT, param2:AttackADT, param3:PlayerModel, param4:Boolean) : Array
      {
         var _loc5_:uint = 0;
         var _loc6_:BaseAction = null;
         var _loc7_:BaseAction = null;
         var _loc8_:BaseAction = null;
         var _loc9_:RunOneByOneDispatchWatcherPrEnd = null;
         if(param1.haveSkillDamageInfo || param1.actionType == 2)
         {
            _loc5_ = uint(PlayerListModel.instance.getPlayerLineMaxDeep(param3.postion.yIndex));
            _loc6_ = getSkillAnimation(param1,param2,param3,BattleConfiger.showAnimation && param4);
            if(param1.actionType != 2)
            {
               _loc7_ = getHitAnimation(param1,param2,param3,BattleConfiger.showAnimation);
               _loc8_ = getUnderHitAnimation(param1,param2,param3,BattleConfiger.showAnimation && param4);
            }
            _loc9_ = new RunOneByOneDispatchWatcherPrEnd();
            if(_loc8_ != null)
            {
               _loc9_.pushOneCommand(_loc8_);
            }
            if(_loc6_ != null || _loc7_ != null)
            {
               if(_loc6_ != null && _loc7_ != null)
               {
                  _loc7_.deepFixTarget = _loc6_;
                  _loc7_.upTarget = false;
                  _loc9_.pushOneCommand(_loc6_);
                  _loc9_.pushOneCommand(_loc7_);
                  _loc9_.watcher = _loc7_;
               }
               else if(_loc6_ != null && _loc7_ == null)
               {
                  _loc9_.pushOneCommand(_loc6_);
                  _loc9_.watcher = _loc6_;
               }
               else if(_loc6_ == null && _loc7_ != null)
               {
                  _loc9_.pushOneCommand(_loc7_);
                  _loc9_.watcher = _loc7_;
               }
               else
               {
                  _loc9_ = null;
               }
            }
         }
         return [_loc9_,_loc6_,_loc7_];
      }
      
      public static function getSkillAnimation(param1:DefenseADT, param2:AttackADT, param3:PlayerModel, param4:Boolean = true) : BaseAction
      {
         var _loc5_:BaseAction = null;
         var _loc10_:int = 0;
         if(!param4)
         {
            return null;
         }
         var _loc6_:String = SkillAndBuffXMLManager.indexSkillAttackName(param1.magicID);
         var _loc7_:uint = uint(SkillAndBuffXMLManager.indexSkillActionPotion(param1.magicID));
         var _loc8_:uint = uint(PlayerListModel.instance.getPlayerLineMaxDeep(param3.postion.yIndex));
         var _loc9_:uint = uint(param3.postion.yIndex);
         if(_loc7_ == BattleConstNames.REMOTE || _loc7_ == BattleConstNames.REMOTE_FIX || _loc7_ == BattleConstNames.REMOTE_FEET)
         {
            _loc5_ = new BaseActionForRemoteAttack(param1.magicID,param2.actorID,param3.postion);
            _loc5_.yIndex = _loc9_;
            _loc5_.deepStart = _loc8_;
         }
         else if(_loc6_ != null && _loc6_ != "")
         {
            _loc10_ = int(SkillAndBuffXMLManager.indexSkillAddEffectPostion(param1.magicID));
            if(_loc10_ <= 0)
            {
               _loc10_ = 3;
            }
            _loc5_ = new BaseActionForPlayAnimationRelateToRolePotion(param3.id,_loc6_,_loc10_);
            _loc5_.yIndex = _loc9_;
            _loc5_.deepStart = _loc8_;
         }
         return _loc5_;
      }
      
      public static function getHitAnimation(param1:DefenseADT, param2:AttackADT, param3:PlayerModel, param4:Boolean = true) : BaseAction
      {
         var _loc5_:BaseAction = null;
         var _loc8_:uint = 0;
         if(!param4)
         {
            return null;
         }
         var _loc6_:uint = uint(PlayerListModel.instance.getPlayerLineMaxDeep(param3.postion.yIndex));
         var _loc7_:String = SkillAndBuffXMLManager.indexSkillHitName(param1.magicID);
         if(_loc7_ != null && _loc7_ != "" && param1.actionType != 4)
         {
            _loc8_ = uint(param3.postion.yIndex);
            _loc5_ = new BaseActionForPlayAnimationRelateToRolePotion(param3.id,_loc7_,2);
            _loc5_.yIndex = _loc8_;
            _loc5_.deepStart = _loc6_ - 1;
         }
         return _loc5_;
      }
      
      public static function getUnderHitAnimation(param1:DefenseADT, param2:AttackADT, param3:PlayerModel, param4:Boolean = true) : BaseAction
      {
         var _loc5_:BaseAction = null;
         var _loc8_:uint = 0;
         if(!param4)
         {
            return null;
         }
         var _loc6_:uint = uint(PlayerListModel.instance.getPlayerLineMaxDeep(param3.postion.yIndex));
         var _loc7_:String = SkillAndBuffXMLManager.indexSkillUnderHitName(param1.magicID);
         if(_loc7_ != null && _loc7_ != "" && param1.actionType != 4)
         {
            _loc8_ = uint(param3.postion.yIndex);
            _loc5_ = new BaseActionForPlayAnimationRelateToRolePotion(param3.id,_loc7_,3,null,SourceManager.instance.underAnimationLayer);
            _loc5_.yIndex = _loc8_;
            _loc5_.deepStart = _loc6_ - 1;
         }
         return _loc5_;
      }
      
      public static function getRefectOfUnderAttackAction(param1:uint, param2:uint, param3:Boolean, param4:uint) : BaseAction
      {
         var _loc5_:BaseAction = null;
         var _loc7_:Point = null;
         var _loc8_:uint = 0;
         var _loc9_:uint = 0;
         var _loc10_:String = null;
         var _loc6_:PlayerModel = PlayerListModel.instance.indexPlayer(param1);
         if(param3 || param2 == 2)
         {
            _loc7_ = new Point(_loc6_.playerUI.x + _loc6_.playerUI.headPoint.x,_loc6_.playerUI.y + _loc6_.playerUI.headPoint.y);
            _loc8_ = uint(_loc6_.postion.yIndex);
            _loc9_ = 0;
            if(_loc6_.playerUI.parent)
            {
               _loc9_ = uint(_loc6_.playerUI.parent.getChildIndex(_loc6_.playerUI));
            }
            else
            {
               _loc9_ = uint(PlayerListModel.instance.getPlayerLineMaxDeep(_loc6_.postion.yIndex));
            }
            _loc10_ = SkillAndBuffXMLManager.indexPlayerUnderAttackAction(param4);
            if(_loc10_ == "beAttack" && param2 == 1)
            {
               _loc5_ = new BaseActionForPlayerUnderAttack(_loc6_.id,0);
               _loc5_.animationDeep = _loc9_;
               _loc5_.yIndex = _loc8_;
            }
            else if(param2 == 2)
            {
               if(SourceManager.instance.hasDefine(_loc6_.materialName + "_jump"))
               {
                  _loc5_ = new BaseActionForRoleAnimation("jump",SourceManager.instance.warLayer,_loc6_.postion.centerPoint.clone(),_loc6_.id,_loc6_.postion.needFlop) as BaseAction;
               }
               else
               {
                  _loc5_ = new BaseActionForRoleAnimation("stand",SourceManager.instance.warLayer,_loc6_.postion.centerPoint.clone(),_loc6_.id,_loc6_.postion.needFlop) as BaseAction;
               }
               (_loc5_ as BaseActionForRoleAnimation).animationDeep = _loc9_;
               (_loc5_ as BaseActionForRoleAnimation).yIndex = _loc8_;
            }
            else if(param2 == 4)
            {
               _loc5_ = new BaseActionForPlayerBlock(param1) as BaseAction;
               _loc5_.animationDeep = _loc9_;
            }
         }
         return _loc5_;
      }
      
      public static function getOneUnderAttackerActions(param1:DefenseADT, param2:AttackADT, param3:Boolean = true, param4:DefenseADT = null) : IAction
      {
         var _loc7_:BaseActionForRageChange = null;
         var _loc8_:BaseActionForModifyPlayer = null;
         var _loc9_:Point = null;
         var _loc10_:uint = 0;
         var _loc11_:uint = 0;
         var _loc12_:Array = null;
         var _loc13_:RunOneByOneDispatchWatcherPrEnd = null;
         var _loc14_:BaseAction = null;
         var _loc15_:BaseAction = null;
         var _loc16_:BaseAction = null;
         var _loc17_:RunInOneTime = null;
         var _loc18_:BaseActionForPlayerBlock = null;
         var _loc19_:String = null;
         var _loc20_:BaseActionForShowMulityHurtNumber = null;
         var _loc21_:BaseActionForShowHpChangeAnimation = null;
         var _loc22_:BaseActionForModifyPlayer = null;
         var _loc23_:BaseActionForShowActionType = null;
         var _loc24_:RunOneByOneDispatchWatcherPrEnd = null;
         var _loc25_:RunInOneTime = null;
         var _loc5_:PlayerModel = PlayerListModel.instance.indexPlayer(param1.uid);
         var _loc6_:RunOneByOneStrick = new RunOneByOneStrick();
         if(param1.haveSkillDamageInfo || param1.actionType == 2)
         {
            _loc8_ = new BaseActionForModifyPlayer(_loc5_.id,false);
            _loc9_ = new Point(_loc5_.playerUI.x + _loc5_.playerUI.headPoint.x,_loc5_.playerUI.y + _loc5_.playerUI.headPoint.y);
            _loc10_ = uint(_loc5_.postion.yIndex);
            _loc11_ = uint(PlayerListModel.instance.getPlayerLineMaxDeep(_loc5_.postion.yIndex));
            _loc12_ = getSkillAnimationPart(param1,param2,_loc5_,param3);
            _loc13_ = _loc12_[0];
            _loc14_ = _loc12_[1];
            _loc15_ = _loc12_[2];
            _loc19_ = SkillAndBuffXMLManager.indexPlayerUnderAttackAction(param1.magicID);
            if(_loc19_ == "beAttack" && param1.actionType != 2 && param1.totalHurt != 0 && param1.actionType != 4)
            {
               _loc16_ = new BaseActionForPlayerUnderAttack(_loc5_.id,param1.totalHurt);
               if(_loc5_.playerUI.parent != null)
               {
                  _loc16_.animationDeep = _loc5_.playerUI.parent.getChildIndex(_loc5_.playerUI);
               }
               _loc16_.yIndex = _loc10_;
            }
            else if(param1.actionType == 2)
            {
               _loc16_ = new BaseActionForRoleAnimation("jump",SourceManager.instance.warLayer,_loc5_.postion.centerPoint.clone(),_loc5_.id,_loc5_.postion.needFlop);
               if(_loc5_.playerUI.parent != null)
               {
                  _loc16_.animationDeep = _loc5_.playerUI.parent.getChildIndex(_loc5_.playerUI);
               }
               _loc16_.yIndex = _loc10_;
            }
            else if(param1.actionType == 4)
            {
               _loc16_ = new BaseActionForPlayerBlock(_loc5_.id);
            }
            if(Boolean(_loc16_) && (Boolean(_loc14_) || Boolean(_loc15_)))
            {
               if(_loc14_ != null)
               {
                  _loc16_.deepFixTarget = _loc14_;
               }
               else
               {
                  _loc16_.deepFixTarget = _loc15_;
               }
               _loc16_.upTarget = false;
            }
            if(param1.totalHurt != 0)
            {
               _loc20_ = new BaseActionForShowMulityHurtNumber(param1);
               _loc21_ = new BaseActionForShowHpChangeAnimation(param1.uid,param1.totalHurt);
            }
            _loc22_ = new BaseActionForModifyPlayer(_loc5_.id,true,SourceManager.instance.warLayer);
            if(param1.actionType > 1)
            {
               _loc9_.y -= 10;
               _loc23_ = new BaseActionForShowActionType(SourceManager.instance.magicLayer,param1.actionType,_loc9_,param1.magicID);
            }
            if(_loc13_ != null && _loc13_.actionNumer > 0)
            {
               _loc6_.pushOneCommand(_loc13_);
            }
            if(_loc16_)
            {
               _loc24_ = new RunOneByOneDispatchWatcherPrEnd();
               _loc24_.pushOneCommand(_loc8_);
               _loc24_.pushOneCommand(_loc16_);
               _loc24_.pushOneCommand(_loc22_);
               _loc24_.watcher = _loc16_;
            }
            if(_loc20_)
            {
               _loc25_ = new RunInOneTime();
               _loc25_.pushOneCommand(_loc20_);
               _loc21_ && _loc25_.pushOneCommand(_loc21_);
            }
            if(_loc23_)
            {
               _loc6_.pushOneCommand(_loc23_);
            }
            if(_loc24_)
            {
               _loc6_.pushOneCommand(_loc24_);
            }
            if(_loc25_)
            {
               _loc6_.pushOneCommand(_loc25_);
            }
         }
         if(Boolean(param2) && param2.rage != 0)
         {
            _loc7_ = new BaseActionForRageChange();
            !_loc7_ && (_loc7_);
            _loc7_.pushRageData(param2.actorID,param2.rage);
            param2.resetRage();
         }
         if(Boolean(param1) && param1.rage != 0)
         {
            _loc7_ = new BaseActionForRageChange();
            !_loc7_ && (_loc7_);
            _loc7_.skill = param2.skillID;
            _loc7_.pushRageData(param1.uid,param1.rage);
            param1.resetRage();
         }
         if(_loc7_)
         {
            _loc6_.pushOneCommand(_loc7_);
         }
         return _loc6_;
      }
      
      public static function generateDefenseCommand(param1:AttackADT, param2:DefenseADTList, param3:AbActionRunner) : void
      {
         var _loc4_:uint = 0;
         var _loc5_:BattleSkillPlayOrderParser = null;
         var _loc6_:String = null;
         var _loc7_:RunInOneTime = null;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:PlayerModel = null;
         var _loc11_:uint = 0;
         if(param1.hasSkill)
         {
            _loc4_ = param1.skillID;
            _loc5_ = new BattleSkillPlayOrderParser();
            _loc6_ = SkillAndBuffXMLManager.indexSkillPlayCommand(_loc4_);
            _loc5_.fakeAnimation(param1,param2,_loc6_);
            param3.pushOneCommand(_loc5_.result);
            _loc8_ = int(param2.beAttackList.length);
            _loc9_ = 0;
            while(_loc9_ < _loc8_)
            {
               if(Boolean(param2.beAttackList[_loc9_].buffInfo) && param2.beAttackList[_loc9_].buffInfo.hasBuffInfo)
               {
                  if(_loc7_ == null)
                  {
                     _loc7_ = new RunInOneTime();
                  }
                  _loc10_ = PlayerListModel.instance.indexPlayer(param2.beAttackList[_loc9_].uid);
                  _loc11_ = PlayerListModel.instance.getPlayerLineMaxDeep(_loc10_.postion.yIndex) + 1;
                  _loc7_.pushOneCommand(BuffParse.getBuffCommand(param2.beAttackList[_loc9_].buffInfo,BattleConstNames.BUFF_WHEN_ACTION,_loc10_.playerUI,_loc11_,1,_loc10_.postion.centerPoint.clone(),_loc10_.postion.needFlop));
               }
               _loc9_++;
            }
            if(_loc7_ != null && _loc7_.actionNumer > 0)
            {
               param3.pushOneCommand(_loc7_);
            }
         }
      }
      
      public static function getOneSpaceMagicActions(param1:Parallelogram, param2:uint, param3:PlayerModel = null) : IAction
      {
         var _loc7_:BaseAction = null;
         var _loc4_:Point = param1.buttomLeftPoint;
         var _loc5_:Point = param1.buttomRightPoint;
         var _loc6_:Point = new Point(_loc4_.x + (_loc5_.x - _loc4_.x) / 2,_loc4_.y);
         var _loc8_:String = SkillAndBuffXMLManager.indexSkillAttackName(param2);
         if(_loc8_ == null || _loc8_ == "")
         {
            _loc7_ = new BaseAction();
         }
         var _loc9_:uint = uint(PlayerListModel.instance.getPlayerLineMinDeep(param1.yIndex));
         var _loc10_:uint = uint(SkillAndBuffXMLManager.indexSkillActionPotion(param2));
         if(_loc10_ == BattleConstNames.REMOTE || _loc10_ == BattleConstNames.REMOTE_FIX || _loc10_ == BattleConstNames.REMOTE_FEET)
         {
            _loc7_ = new BaseActionForPlayAnimation(_loc8_,SourceManager.instance.warLayer,param1.abseluteCenterPoint);
            _loc7_.deepStart = _loc9_;
            _loc7_.yIndex = param1.yIndex;
         }
         else if(Boolean(param3) && Boolean(param1))
         {
            _loc7_ = new BaseActionForRemoteAttack(param2,param3.id,param1);
            _loc7_.deepStart = _loc9_;
            _loc7_.yIndex = param1.yIndex;
         }
         return _loc7_;
      }
   }
}

