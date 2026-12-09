package copy.view
{
   import com.greensock.TweenLite;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.display.Stage;
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.system.ApplicationDomain;
   import flash.utils.Dictionary;
   import flash.utils.Timer;
   import game.data.MainData;
   import game.data.copy.CopyInfo;
   import game.manager.UrlManager;
   import game.xmlParsers.copy.Army;
   import game.xmlParsers.copy.CopyManager;
   import game.xmlParsers.copy.CopyTeam;
   import mmo.Core;
   import mmo.ui.control.UISprite;
   
   public class AbstractCopyMap extends UISprite
   {
      
      public static const ELITE_ENEMY_DATA:String = "elite_enemy_data";
      
      public static const CORPS_ENEMY_DATA:String = "corps_enemy_data";
      
      public static const COPY_ENTRANCE_DATA:String = "copy_entrance_data";
      
      public static const COMMON_ENEMY_DATA:String = "common_enemy_data";
      
      public static const BORN_EFFECTS_PLAY_OVER:String = "bornEffectsPlayOver";
      
      private static const VIEW_WIDTH:int = 1260;
      
      private static const VIEW_HEIGHT:int = 660;
      
      private var _copyMapData:XML;
      
      private var _backLayer:Sprite;
      
      private var _foreLayer:Sprite;
      
      private var _modelLayer:Sprite;
      
      private var _corpsArr:Array;
      
      private var _stage:Stage;
      
      private var _enemyArr:Array;
      
      private var _specialEnemyArr:Array;
      
      private var _copyEntranceArr:Array;
      
      private var _armyID2CopyModel:Dictionary;
      
      private var _centerPoint:Point;
      
      private var _bornList:Array;
      
      private var _bornTimer:Timer;
      
      private var _currentAttackArmyPosition:Point = new Point();
      
      public function AbstractCopyMap(param1:XML = null)
      {
         super();
         this._copyMapData = param1;
         this._armyID2CopyModel = new Dictionary();
         this._backLayer = new Sprite();
         this._foreLayer = new Sprite();
         this._foreLayer.mouseEnabled = this._foreLayer.mouseChildren = false;
         this._modelLayer = new Sprite();
         this._enemyArr = [];
         this._specialEnemyArr = [];
         this._copyEntranceArr = [];
         this._corpsArr = [];
         if(this._copyMapData)
         {
            this.parseData(param1);
         }
         this._backLayer.addEventListener(MouseEvent.MOUSE_DOWN,this.onMouseDown);
         addEventListener(Event.ADDED_TO_STAGE,this.onAddedToStageHandler);
         addEventListener(Event.REMOVED_FROM_STAGE,this.onRemovedFromStage);
         addEventListener(BORN_EFFECTS_PLAY_OVER,this.onBornEffectsPlayOver);
      }
      
      public function get copyMapData() : XML
      {
         return this._copyMapData;
      }
      
      public function set copyMapData(param1:XML) : void
      {
         this._copyMapData = param1;
         this.clearChildren(this._backLayer);
         this.clearChildren(this._foreLayer);
         this.clearChildren(this._modelLayer);
         this._enemyArr.length = 0;
         this._specialEnemyArr.length = 0;
         this._copyEntranceArr.length = 0;
         this._corpsArr.length = 0;
         this.parseData(this._copyMapData);
      }
      
      private function clearChildren(param1:DisplayObjectContainer) : void
      {
         while(param1.numChildren)
         {
            param1.removeChildAt(0);
         }
      }
      
      private function onBornEffectsPlayOver(param1:Event) : void
      {
         if(stage != null)
         {
            stage.mouseChildren = true;
         }
      }
      
      private function onRemovedFromStage(param1:Event) : void
      {
         stage.removeEventListener(MouseEvent.MOUSE_UP,this.onMouseUp);
         stage.mouseChildren = true;
      }
      
      private function onAddedToStageHandler(param1:Event) : void
      {
         this._stage = stage;
         stage.addEventListener(Event.RESIZE,this.onResize);
         this._centerPoint = this._centerPoint || new Point();
      }
      
      private function onMouseDown(param1:MouseEvent) : void
      {
         stage.addEventListener(MouseEvent.MOUSE_UP,this.onMouseUp);
         var _loc2_:Number = this._backLayer.width - stage.stageWidth;
         var _loc3_:Number = this._backLayer.height - stage.stageHeight;
         startDrag(false,new Rectangle(-_loc2_,-_loc3_,_loc2_,_loc3_));
      }
      
      private function onResize(param1:Event) : void
      {
         this.checkCut();
      }
      
      private function onMouseUp(param1:MouseEvent) : void
      {
         stage.removeEventListener(MouseEvent.MOUSE_UP,this.onMouseDown);
         stopDrag();
      }
      
      private function clickCommonEnemy_Handler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         dispatchEvent(new DataEvent(COMMON_ENEMY_DATA,false,false,BaseModel(param1.target).id));
      }
      
      private function checkCut() : void
      {
         if(!stage)
         {
            return;
         }
         if(x > 0)
         {
            x = 0;
         }
         if(y > 0)
         {
            y = 0;
         }
         if(x < stage.stageWidth - this._backLayer.width)
         {
            x = stage.stageWidth - this._backLayer.width;
         }
         if(y < stage.stageHeight - this._backLayer.height)
         {
            y = stage.stageHeight - this._backLayer.height;
         }
      }
      
      private function parseData(param1:XML) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc4_:XML = null;
         var _loc5_:XML = null;
         var _loc6_:XML = null;
         var _loc7_:int = 0;
         var _loc8_:BaseModel = null;
         this._armyID2CopyModel = new Dictionary();
         for each(_loc4_ in param1.models[0].children())
         {
            for each(_loc5_ in _loc4_.children())
            {
               _loc2_ = Number(_loc5_.@x);
               _loc3_ = Number(_loc5_.@y);
               for each(_loc6_ in _loc5_.looks[0].look)
               {
                  _loc7_ = int(_loc6_.@armyID);
                  switch(_loc4_.name().toString())
                  {
                     case "normal":
                        _loc8_ = new ArmyModel();
                        this._enemyArr.push(_loc8_);
                        _loc8_.id = _loc7_.toString();
                        _loc8_.setToolTip(CopyManager.getArmy(_loc7_).name);
                        _loc8_.addEventListener(MouseEvent.CLICK,this.clickCommonEnemy_Handler);
                        this._armyID2CopyModel[_loc8_.id] = _loc8_;
                        break;
                     case "corps":
                        _loc8_ = new ArmyModel();
                        this._corpsArr.push(_loc8_);
                        _loc8_.id = _loc7_.toString();
                        _loc8_.setToolTip(CopyManager.getCopyTeam(_loc7_).name);
                        _loc8_.addEventListener(MouseEvent.CLICK,this.clickCorpsEnemy_Handler);
                        this._armyID2CopyModel[_loc8_.id] = _loc8_;
                        break;
                     case "copyEntrance":
                        _loc8_ = new CopyEntranceModel();
                        this._copyEntranceArr.push(_loc8_);
                        _loc8_.id = _loc7_.toString();
                        _loc8_.setToolTip(CopyManager.getCopy(_loc7_).name);
                        _loc8_.addEventListener(MouseEvent.CLICK,this.clickCopyEntrance_Handler);
                  }
                  _loc8_.modelURL = UrlManager.getCopyMapAssets("models",_loc6_.@modelURL.toString());
                  _loc8_.x = _loc2_;
                  _loc8_.y = _loc3_;
                  this._modelLayer.addChild(_loc8_);
               }
            }
         }
         this.sortChildrenByY(this._modelLayer);
         this.onAssetsComplete();
      }
      
      private function clickCorpsEnemy_Handler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         dispatchEvent(new DataEvent(CORPS_ENEMY_DATA,false,false,BaseModel(param1.target).id));
      }
      
      private function clickCopyEntrance_Handler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         dispatchEvent(new DataEvent(COPY_ENTRANCE_DATA,false,false,BaseModel(param1.target).id));
      }
      
      public function playBuriedCopyEffect(param1:Boolean) : void
      {
         var _loc2_:BaseModel = null;
         for each(_loc2_ in this._copyEntranceArr)
         {
            _loc2_.alpha = 0;
            TweenLite.to(_loc2_,1,{"alpha":1});
         }
      }
      
      public function setCopyEntranceStateByCopyOpenInfo(param1:Array) : void
      {
         var _loc2_:BaseModel = null;
         for each(_loc2_ in this._copyEntranceArr)
         {
            _loc2_.visible = param1.indexOf(int(_loc2_.id)) != -1;
         }
      }
      
      public function setCopyModelStateByDefeatInfo(param1:Array) : void
      {
         var copyModel:ArmyModel = null;
         var mx:Number = NaN;
         var my:Number = NaN;
         var point:Point = null;
         var army:Army = null;
         var defeat:Boolean = false;
         var defeatDisappear:Boolean = false;
         var taskOK:Boolean = false;
         var taskID:Boolean = false;
         var armiesNeedToSeeOK:Boolean = false;
         var armiesCanAttackOK:Boolean = false;
         var ct:CopyTeam = null;
         var defeatInfo:Array = param1;
         var armyIsDefeat:Function = function(param1:*):Boolean
         {
            return defeatInfo.indexOf(param1) != -1;
         };
         var armiesNeedToSeeAllDefeat:Function = function(param1:Army):Boolean
         {
            var _loc3_:* = undefined;
            var _loc2_:Array = param1.armiesNeedToSee;
            for each(_loc3_ in _loc2_)
            {
               if(!armyIsDefeat(_loc3_))
               {
                  return false;
               }
            }
            return true;
         };
         var armiesBeforeAllDefeat:Function = function(param1:Army):Boolean
         {
            var _loc3_:* = undefined;
            var _loc2_:Array = param1.armiesBefore;
            for each(_loc3_ in _loc2_)
            {
               if(!armyIsDefeat(_loc3_))
               {
                  return false;
               }
            }
            return true;
         };
         var checkTaskIsExcuting:Function = function(param1:*):Boolean
         {
            var _loc3_:int = 0;
            var _loc2_:Function = MainData.getInstance().taskData.hasExecutingTask;
            if(param1 is Array)
            {
               for each(_loc3_ in param1)
               {
                  if(_loc2_(_loc3_))
                  {
                     return true;
                  }
               }
               return false;
            }
            return _loc2_(param1);
         };
         var canAttackArmyArr:Array = [];
         for each(copyModel in this._enemyArr)
         {
            army = CopyManager.getArmy(int(copyModel.id));
            defeat = armyIsDefeat(copyModel.id);
            defeatDisappear = Boolean(army.disappearedAfterDefeat);
            taskOK = !army.taskNeed || Boolean(checkTaskIsExcuting(army.taskNeed));
            taskID = checkTaskIsExcuting(army.taskID);
            armiesNeedToSeeOK = armiesNeedToSeeAllDefeat(army);
            armiesCanAttackOK = armiesBeforeAllDefeat(army);
            if(!defeat && armiesCanAttackOK)
            {
               canAttackArmyArr.push(copyModel);
            }
            copyModel.setState(defeat,defeatDisappear,taskOK,taskID,armiesNeedToSeeOK,armiesCanAttackOK,this.armieshasPrize(int(copyModel.id)));
            if(!defeat && taskOK && armiesNeedToSeeOK && armiesCanAttackOK)
            {
               this._currentAttackArmyPosition.x = copyModel.x;
               this._currentAttackArmyPosition.y = copyModel.y;
            }
         }
         for each(copyModel in this._corpsArr)
         {
            ct = CopyManager.getCopyTeam(int(copyModel.id));
            defeat = armyIsDefeat(copyModel.id);
            defeatDisappear = false;
            taskOK = !ct.taskNeed || Boolean(checkTaskIsExcuting(ct.taskNeed));
            taskID = false;
            armiesNeedToSeeOK = armyIsDefeat(ct.showKeyArmyId.toString());
            armiesCanAttackOK = armyIsDefeat(ct.attackKeyArmyId.toString());
            if(!defeat && armiesCanAttackOK)
            {
               canAttackArmyArr.push(copyModel);
            }
            copyModel.setState(defeat,defeatDisappear,taskOK,taskID,armiesNeedToSeeOK,armiesCanAttackOK,this.armieshasPrize(int(copyModel.id)));
         }
         mx = 0;
         my = 0;
         for each(copyModel in canAttackArmyArr)
         {
            mx += copyModel.x;
            my += copyModel.y;
         }
         point = new Point(mx / canAttackArmyArr.length,my / canAttackArmyArr.length);
         this.setMapPositionByPoint(point);
         this.setBornList();
      }
      
      protected function armieshasPrize(param1:int) : Boolean
      {
         return false;
      }
      
      public function get currentAttackArmyPosition() : Point
      {
         return this._currentAttackArmyPosition;
      }
      
      private function setMapPositionByPoint(param1:Point) : void
      {
         this._centerPoint = param1;
         this.refreshPosion();
      }
      
      private function refreshPosion() : void
      {
         if(!this._centerPoint)
         {
            return;
         }
         if(!stage)
         {
            return;
         }
         if(!this._centerPoint.x)
         {
            this._centerPoint.x = this._backLayer.width / 2;
         }
         if(!this._centerPoint.y)
         {
            this._centerPoint.y = this._backLayer.height / 2;
         }
         x = stage.stageWidth / 2 - this._centerPoint.x;
         y = stage.stageHeight / 2 - this._centerPoint.y;
         this.checkCut();
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this.close();
      }
      
      public function close() : void
      {
         var _loc2_:BaseModel = null;
         var _loc1_:Array = this._enemyArr.concat(this._corpsArr).concat(this._copyEntranceArr);
         for each(_loc2_ in _loc1_)
         {
            _loc2_.dispose();
         }
         this._stage.removeEventListener(Event.RESIZE,this.onResize);
         this._stage = null;
         if(this._bornTimer)
         {
            this._bornTimer.reset();
            this._bornTimer = null;
         }
      }
      
      private function onAssetsComplete() : void
      {
         var _loc1_:String = this.copyMapData.background[0].toString();
         var _loc2_:String = this.copyMapData.foreground[0].toString();
         _loc1_ = UrlManager.getCopyMapAssets("backgrounds",_loc1_);
         _loc2_ = UrlManager.getCopyMapAssets("foregrounds",_loc2_);
         this.clearChildren(this._backLayer);
         this.clearChildren(this._foreLayer);
         if(Core.dataLib.chkData(_loc1_))
         {
            if(Core.dataLib.getObject(_loc1_) is BitmapData)
            {
               this._backLayer.addChild(Core.dataLib.getImg(_loc1_));
               this.handleMapArea();
            }
            else if(Core.dataLib.getObject(_loc1_) is DisplayObject)
            {
               this._backLayer.addChild(Core.dataLib.getObject(_loc1_) as DisplayObject);
            }
         }
         if(Core.dataLib.chkData(_loc2_))
         {
            if(Core.dataLib.getObject(_loc2_) is BitmapData)
            {
               this._foreLayer.addChild(Core.dataLib.getImg(_loc2_));
            }
            else if(Core.dataLib.getObject(_loc2_) is DisplayObject)
            {
               this._foreLayer.addChild(Core.dataLib.getObject(_loc2_) as DisplayObject);
            }
         }
         var _loc3_:int = int(this._enemyArr.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            this._enemyArr[_loc4_].refreshModelAsset();
            _loc4_++;
         }
         _loc3_ = int(this._corpsArr.length);
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            this._corpsArr[_loc4_].refreshModelAsset();
            _loc4_++;
         }
         _loc3_ = int(this._copyEntranceArr.length);
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            this._copyEntranceArr[_loc4_].refreshModelAsset();
            _loc4_++;
         }
         addChild(this._backLayer);
         addChild(this._modelLayer);
         addChild(this._foreLayer);
      }
      
      private function handleMapArea() : void
      {
         this.refreshPosion();
      }
      
      private function clickEliteEnemy_Handler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         dispatchEvent(new DataEvent(ELITE_ENEMY_DATA,false,false,ArmyModel(param1.target).id));
      }
      
      private function sortChildrenByY(param1:DisplayObjectContainer) : void
      {
         var _loc4_:int = 0;
         var _loc5_:DisplayObject = null;
         var _loc6_:DisplayObject = null;
         var _loc2_:int = param1.numChildren;
         var _loc3_:* = _loc2_;
         while(_loc3_ >= 0)
         {
            _loc4_ = 0;
            while(_loc4_ < _loc3_ - 1)
            {
               _loc5_ = param1.getChildAt(_loc4_);
               _loc6_ = param1.getChildAt(_loc4_ + 1);
               if(_loc5_.y > _loc6_.y)
               {
                  param1.swapChildrenAt(_loc4_,_loc4_ + 1);
               }
               _loc4_++;
            }
            _loc3_--;
         }
      }
      
      private function setBornList() : void
      {
         var _loc2_:* = undefined;
         var _loc3_:int = 0;
         this._bornList = this.retriveBornList();
         var _loc1_:Array = this._enemyArr.concat(this._specialEnemyArr).concat(this._corpsArr);
         for each(_loc2_ in _loc1_)
         {
            if(!_loc2_.visible && this._bornList.indexOf(int(_loc2_.id)) != -1)
            {
               this._bornList.splice(this._bornList.indexOf(int(_loc2_.id)),1);
            }
         }
         for each(_loc3_ in this._bornList)
         {
            this._armyID2CopyModel[_loc3_].mouseEnabled = false;
            this._armyID2CopyModel[_loc3_].alpha = 0;
         }
      }
      
      protected function retriveBornList() : Array
      {
         var _loc1_:CopyInfo = MainData.getInstance().copyData.getCurrentCopyInfo();
         return _loc1_.getBornList();
      }
      
      public function playBornEffect() : void
      {
         if(!stage)
         {
            return;
         }
         stage.mouseChildren = false;
         if(this._bornList.length)
         {
            this._bornTimer = this._bornTimer || new Timer(500);
            this._bornTimer.reset();
            this._bornTimer.repeatCount = this._bornList.length;
            this._bornTimer.addEventListener(TimerEvent.TIMER,this.onTimer);
            this._bornTimer.addEventListener(TimerEvent.TIMER_COMPLETE,this.onTimerComplete);
            this._bornTimer.start();
         }
         else
         {
            dispatchEvent(new Event(BORN_EFFECTS_PLAY_OVER));
         }
      }
      
      private function effectsPlay(param1:Array, param2:int) : void
      {
         var effectsClass:Class;
         var model:ArmyModel;
         var effects:MovieClip;
         var aid:int = 0;
         var arr:Array = param1;
         var index:int = param2;
         if(arr.length == 0)
         {
            return;
         }
         effectsClass = ApplicationDomain.currentDomain.getDefinition("copy.CopyBornEffects") as Class;
         aid = int(arr[index]);
         model = this._armyID2CopyModel[aid];
         if(!model)
         {
            throw new Error("id为" + aid + "的模型不存在");
         }
         effects = new effectsClass();
         effects.x = model.x;
         effects.y = model.y;
         addChild(effects);
         TweenLite.to(model,1,{
            "autoAlpha":1,
            "onComplete":this.resetModelMouseEnabled,
            "onCompleteParams":[model]
         });
         try
         {
            CopyManager.getArmy(aid).borned = true;
         }
         catch(err:Error)
         {
            CopyManager.getCopyTeam(aid).borned = true;
         }
      }
      
      private function resetModelMouseEnabled(... rest) : void
      {
         rest[0].mouseEnabled = true;
      }
      
      private function onTimerComplete(param1:TimerEvent) : void
      {
         var t:Timer;
         var event:TimerEvent = param1;
         event.target.removeEventListener(TimerEvent.TIMER,this.onTimer);
         event.target.removeEventListener(TimerEvent.TIMER_COMPLETE,this.onTimerComplete);
         t = new Timer(1000,1);
         t.addEventListener(TimerEvent.TIMER,function(param1:TimerEvent):void
         {
            param1.target.removeEventListener(param1.type,arguments.callee);
            dispatchEvent(new Event(BORN_EFFECTS_PLAY_OVER));
         });
         t.start();
      }
      
      private function onTimer(param1:TimerEvent) : void
      {
         var _loc2_:Timer = param1.target as Timer;
         this.effectsPlay(this._bornList,_loc2_.currentCount - 1);
      }
   }
}

