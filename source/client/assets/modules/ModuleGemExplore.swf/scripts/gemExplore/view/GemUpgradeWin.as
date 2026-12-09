package gemExplore.view
{
   import com.greensock.TweenMax;
   import com.greensock.easing.Linear;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import game.data.MainData;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import gemExplore.mediator.GemUpgradeMediator;
   import gemExplore.util.ExploreUtil;
   import gemExplore.view.ui.GemUpgradeUI;
   import gemExplore.view.ui.component.IntegralGem;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.window.PopUpWindow;
   
   public class GemUpgradeWin extends PopUpWindow
   {
      
      public static const WIDTH:int = 542;
      
      public static const HEIGHT:int = 554;
      
      private var _moveGemArr:Array = [];
      
      private var _initExplodeSpaceArr:Array = [];
      
      private var _gemData:Object;
      
      private var _luckilyData:Object;
      
      private var _disapperNumTotal:int = 0;
      
      private var _explodeDisappearNum:int = 0;
      
      private var _moveGemNum:int = 0;
      
      private var _initGemArr:Array = [];
      
      private var _explodeGemArr:Array = [];
      
      private var _initSpace:int;
      
      private var _getScore:Number;
      
      private var _bombExplodeAll:MovieClip;
      
      public var gemUpgradeUI:GemUpgradeUI;
      
      public var disappearGemArr:Array = [];
      
      public function GemUpgradeWin()
      {
         var _loc2_:Array = null;
         super(WIDTH,HEIGHT);
         this.setTitleImageData(UIManager.getUISkin("gemIntegralTitle").bitmapData);
         this.isLive = false;
         this.gemUpgradeUI = new GemUpgradeUI();
         pane.addChild(this.gemUpgradeUI);
         this.gemUpgradeUI.selectGridHandler = this.selectGridHandler;
         this.gemUpgradeUI.cancelGridHandler = this.resetDisapperGems;
         var _loc1_:int = 0;
         while(_loc1_ < ExploreUtil.EXPLODE_SIZE)
         {
            _loc2_ = [];
            this._moveGemArr.push(_loc2_);
            _loc1_++;
         }
         this._bombExplodeAll = AssetManager.getMc("GemExplodeAll");
         this._bombExplodeAll.x = 213;
         this._bombExplodeAll.y = 330;
         this._bombExplodeAll.gotoAndStop(1);
         this._bombExplodeAll.addEventListener(Event.COMPLETE,this.explodeAllComplete);
         AppFacade.instance.registerMediator(new GemUpgradeMediator(this));
      }
      
      private function resetDisapperGems() : void
      {
         var _loc1_:IntegralGem = null;
         for each(_loc1_ in this.disappearGemArr)
         {
            _loc1_.isSelect = false;
            _loc1_.setSelectEffect(false);
         }
         this.disappearGemArr.length = 0;
         this._initExplodeSpaceArr.length = 0;
         this._explodeGemArr.length = 0;
         this._initGemArr.length = 0;
      }
      
      private function selectGridHandler(param1:int, param2:int, param3:int) : void
      {
         var _loc10_:Dictionary = null;
         var _loc11_:String = null;
         var _loc12_:Array = null;
         var _loc13_:int = 0;
         var _loc14_:int = 0;
         var _loc15_:IntegralGem = null;
         var _loc16_:int = 0;
         var _loc17_:Point = null;
         if(!this.gemUpgradeUI.isCanSelect)
         {
            return;
         }
         this.resetDisapperGems();
         this._initSpace = param1;
         if(param1 >= ExploreUtil.EXPLODE_SIZE)
         {
            _loc10_ = this.gemUpgradeUI.gemsDic;
            for(_loc11_ in _loc10_)
            {
               _loc15_ = _loc10_[_loc11_];
               _loc15_.isSelect = true;
               _loc15_.setSelectEffect(true,param1);
               this.disappearGemArr.push(_loc15_);
               this._initGemArr.push(_loc15_);
            }
            _loc12_ = ExploreUtil.getDisapperScore(this.disappearGemArr);
            _loc13_ = int(_loc12_[0]);
            _loc14_ = int(_loc12_[2]);
            this.gemUpgradeUI.updateIntegral(_loc13_,_loc14_);
            return;
         }
         var _loc4_:int = Math.ceil((param1 - 1) / 2);
         if(_loc4_ <= 0)
         {
            return;
         }
         var _loc5_:int = param2;
         var _loc6_:int = param3;
         if(_loc5_ >= ExploreUtil.EXPLODE_SIZE || _loc6_ >= ExploreUtil.EXPLODE_SIZE)
         {
            return;
         }
         var _loc7_:int = _loc5_ - _loc4_;
         var _loc8_:int = _loc6_ - _loc4_;
         var _loc9_:int = 0;
         while(_loc9_ < param1)
         {
            _loc16_ = 0;
            while(_loc16_ < param1)
            {
               _loc17_ = new Point(_loc7_ + _loc16_,_loc8_ + _loc9_);
               if(!(_loc7_ + _loc16_ < 0 || _loc8_ + _loc9_ < 0 || _loc7_ + _loc16_ >= ExploreUtil.EXPLODE_SIZE || _loc8_ + _loc9_ >= ExploreUtil.EXPLODE_SIZE))
               {
                  this._initExplodeSpaceArr.push(_loc17_);
               }
               _loc16_++;
            }
            _loc9_++;
         }
         this.getDissapperGems(param1,param2,param3);
      }
      
      private function isInInitSpace(param1:int, param2:int) : Boolean
      {
         var _loc3_:Point = null;
         for each(_loc3_ in this._initExplodeSpaceArr)
         {
            if(_loc3_.x == param1 && _loc3_.y == param2)
            {
               return true;
            }
         }
         return false;
      }
      
      private function getDissapperGems(param1:int, param2:int, param3:int) : void
      {
         var _loc15_:int = 0;
         var _loc16_:IntegralGem = null;
         var _loc4_:int = int(MainData.getInstance().userData.vip);
         var _loc5_:int = ExploreUtil.getCanSeeAreaVip();
         var _loc6_:int = Math.ceil((param1 - 1) / 2);
         if(_loc6_ <= 0)
         {
            return;
         }
         var _loc7_:int = param2;
         var _loc8_:int = param3;
         if(_loc7_ >= ExploreUtil.EXPLODE_SIZE || _loc8_ >= ExploreUtil.EXPLODE_SIZE)
         {
            return;
         }
         var _loc9_:int = _loc7_ - _loc6_;
         var _loc10_:int = _loc8_ - _loc6_;
         var _loc11_:int = 0;
         while(_loc11_ < param1)
         {
            _loc15_ = 0;
            while(_loc15_ < param1)
            {
               if(!(_loc9_ + _loc15_ < 0 || _loc10_ + _loc11_ < 0 || _loc9_ + _loc15_ >= ExploreUtil.EXPLODE_SIZE || _loc10_ + _loc11_ >= ExploreUtil.EXPLODE_SIZE))
               {
                  _loc16_ = this.gemUpgradeUI.fetchGem(_loc9_ + _loc15_,_loc10_ + _loc11_);
                  if(_loc16_)
                  {
                     if(!_loc16_.isSelect)
                     {
                        _loc16_.isSelect = true;
                        if(this.isInInitSpace(_loc9_ + _loc15_,_loc10_ + _loc11_))
                        {
                           _loc16_.setSelectEffect(true,this._initSpace);
                           if(_loc16_.gemType == 1)
                           {
                              this._explodeGemArr.push(_loc16_);
                           }
                           else
                           {
                              this._initGemArr.push(_loc16_);
                           }
                        }
                        else
                        {
                           _loc16_.setSelectEffect(_loc4_ >= _loc5_,this._initSpace);
                           this._explodeGemArr.push(_loc16_);
                        }
                        this.disappearGemArr.push(_loc16_);
                        if(_loc16_.gemType == 1)
                        {
                           this.getDissapperGems(_loc16_.bombSpace,_loc16_.pointX,_loc16_.pointY);
                        }
                     }
                  }
               }
               _loc15_++;
            }
            _loc11_++;
         }
         var _loc12_:Array = ExploreUtil.getDisapperScore(this.disappearGemArr);
         var _loc13_:int = int(_loc12_[0]);
         var _loc14_:int = int(_loc12_[2]);
         this.gemUpgradeUI.updateIntegral(_loc13_,_loc14_);
      }
      
      private function explodeAllComplete(param1:Event) : void
      {
         var _loc2_:IntegralGem = null;
         this._bombExplodeAll.gotoAndStop(1);
         this._bombExplodeAll.parent && this._bombExplodeAll.parent.removeChild(this._bombExplodeAll);
         for each(_loc2_ in this._initGemArr)
         {
            _loc2_.clear(false);
         }
         this._initGemArr.length = 0;
         this.disappearGemArr.length = 0;
      }
      
      private function gemDisappearComplete() : void
      {
         var _loc1_:IntegralGem = null;
         var _loc2_:int = 0;
         --this._disapperNumTotal;
         if(this._disapperNumTotal == this._explodeDisappearNum)
         {
            this.gemUpgradeUI.changeScore(String(this._getScore));
            for each(_loc1_ in this._explodeGemArr)
            {
               _loc1_.clear();
            }
            this._explodeGemArr.length = 0;
         }
         if(this._disapperNumTotal <= 0)
         {
            this.gemUpgradeUI.changeScore(String(this._getScore));
            _loc2_ = 0;
            while(_loc2_ < ExploreUtil.EXPLODE_SIZE)
            {
               if(this._moveGemArr[_loc2_].length != 0)
               {
                  this.setDisapperGemMove(this._moveGemArr[_loc2_],_loc2_);
               }
               _loc2_++;
            }
         }
      }
      
      private function setDisapperGemMove(param1:Array, param2:int) : void
      {
         var distance:int;
         var len:int;
         var baseTime:Number;
         var gem:IntegralGem = null;
         var i:int = 0;
         var addGem:IntegralGem = null;
         var moveGem:IntegralGem = null;
         var moveArr:Array = param1;
         var indexColumn:int = param2;
         var minY:int = ExploreUtil.EXPLODE_SIZE - 1;
         var maxY:int = 0;
         for each(gem in moveArr)
         {
            minY = gem.pointY <= minY ? gem.pointY : minY;
            maxY = gem.pointY <= maxY ? maxY : gem.pointY;
         }
         if(minY != 0)
         {
            i = minY - 1;
            while(i >= 0)
            {
               addGem = this.gemUpgradeUI.fetchGem(indexColumn,i);
               moveArr.push(addGem);
               i--;
            }
         }
         distance = (maxY - minY + 1) * ExploreUtil.GEM_IMG_SIZE;
         i = 0;
         len = int(moveArr.length);
         this._moveGemNum += len;
         baseTime = 0.0017 * distance;
         while(i < len)
         {
            moveGem = moveArr[i];
            moveGem.y -= distance;
            moveGem.setGemInfo(this._gemData[moveGem.pointX + "," + moveGem.pointY],this._luckilyData);
            TweenMax.to(moveGem,baseTime,{
               "y":moveGem.originalY,
               "delay":0.03,
               "ease":Linear.easeNone,
               "onComplete":function():void
               {
                  var _loc2_:int = int(_moveGemNum - 1);
                  _moveGemNum = _loc2_;
                  _moveGemNum = _moveGemNum < 0 ? 0 : _moveGemNum;
                  if(_moveGemNum <= 0)
                  {
                     gemUpgradeUI.isCanSelect = true;
                  }
               }
            });
            i++;
         }
         moveArr.length = 0;
      }
      
      public function updateDisapper(param1:Object, param2:Object, param3:Number) : void
      {
         var sortMoveY:Function;
         var gem:IntegralGem = null;
         var toX:int = 0;
         var initGem:IntegralGem = null;
         var gemData:Object = param1;
         var luckilyData:Object = param2;
         var score:Number = param3;
         this._getScore = score;
         this._disapperNumTotal = this.disappearGemArr.length;
         if(this._disapperNumTotal > 0)
         {
            this.gemUpgradeUI.isCanSelect = false;
         }
         this._explodeDisappearNum = this._explodeGemArr.length;
         this._luckilyData = luckilyData;
         this._gemData = gemData;
         for each(gem in this.disappearGemArr)
         {
            if(gem.disapperCompleteFn == null)
            {
               gem.disapperCompleteFn = this.gemDisappearComplete;
            }
            toX = gem.pointX;
            if(toX >= 0 && toX <= ExploreUtil.EXPLODE_SIZE)
            {
               sortMoveY = function(param1:IntegralGem, param2:IntegralGem):int
               {
                  if(param1.pointY < param2.pointY)
                  {
                     return 1;
                  }
                  if(param1.pointY > param2.pointY)
                  {
                     return -1;
                  }
                  return 0;
               };
               this._moveGemArr[toX].push(gem);
               this._moveGemArr[toX].sort(sortMoveY);
            }
         }
         if(this._initSpace == ExploreUtil.EXPLODE_SIZE)
         {
            this._bombExplodeAll.gotoAndPlay(1);
            this.addChild(this._bombExplodeAll);
         }
         else
         {
            for each(initGem in this._initGemArr)
            {
               initGem.clear();
            }
            this._initGemArr.length = 0;
            this.disappearGemArr.length = 0;
         }
      }
      
      public function playAllExplode() : void
      {
         this._bombExplodeAll.gotoAndPlay(1);
         this.addChild(this._bombExplodeAll);
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(GemUpgradeMediator.NAME);
         this.gemUpgradeUI.clearTweenGrain();
         if(PopUpCenter.containsWin(GemMazeHelpWin.NAME))
         {
            PopUpCenter.removePopUp(GemMazeHelpWin.NAME);
         }
         super.dispose();
      }
   }
}

