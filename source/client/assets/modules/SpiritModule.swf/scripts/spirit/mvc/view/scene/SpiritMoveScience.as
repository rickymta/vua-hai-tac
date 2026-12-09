package spirit.mvc.view.scene
{
   import com.greensock.TweenLite;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   import game.data.spirit.SpiritData;
   import game.manager.AssetManager;
   import mmo.ui.control.UISprite;
   
   public class SpiritMoveScience extends UISprite
   {
      
      private var stgW:int = 850;
      
      private var stgH:int = 510;
      
      private var selectSpirit:SpiritRole;
      
      private var rotations:Array = [0,45,90,135,180,225,270,315];
      
      private var spiritMcList:Array = [];
      
      private var spiritIdList:Array;
      
      private var move:int;
      
      private var selectedMC:MovieClip;
      
      private var preRole:int;
      
      private var index:int;
      
      public function SpiritMoveScience()
      {
         super();
      }
      
      public function setData(param1:Dictionary, param2:String) : void
      {
         var _loc4_:String = null;
         var _loc5_:SpiritRole = null;
         this.spiritIdList = [];
         var _loc3_:int = 0;
         for(_loc4_ in param1)
         {
            _loc5_ = this.getSpiritRoleByUid(param1[_loc4_].uid);
            if(_loc5_)
            {
               _loc5_.updateSpiritData(param1[_loc4_],param2);
            }
            else
            {
               _loc5_ = this.createSpiritRole(param1[_loc4_],param2);
            }
            this.moveOver(_loc5_);
         }
      }
      
      public function clearAll() : void
      {
         this.spiritIdList = [];
         this.selectSpirit = null;
         this.clearAllChild(this);
      }
      
      public function delSpirit(param1:String) : void
      {
         if(Boolean(this.selectSpirit) && this.selectSpirit.name == param1)
         {
            this.selectSpirit = null;
         }
         var _loc2_:SpiritRole = getChildByName(param1) as SpiritRole;
         if(!_loc2_)
         {
            return;
         }
         this.spiritMcList.splice(this.spiritMcList.indexOf(_loc2_),1);
         _loc2_ && _loc2_.dispose();
         _loc2_ && _loc2_.parent && _loc2_.parent.removeChild(_loc2_);
         _loc2_ = null;
      }
      
      public function addSpirit(param1:SpiritData, param2:String) : void
      {
         var _loc3_:SpiritRole = this.createSpiritRole(param1,param2);
         this.moveSpirit(_loc3_);
      }
      
      private function changeFrameHandler(param1:Event) : void
      {
         this.spiritMcList.sortOn("y");
         var _loc2_:SpiritRole = null;
         var _loc3_:SpiritRole = null;
         var _loc4_:int = int(this.spiritMcList.length);
         var _loc5_:uint = 0;
         while(_loc5_ < _loc4_)
         {
            _loc2_ = this.spiritMcList[_loc5_];
            _loc3_ = getChildAt(_loc5_) as SpiritRole;
            if(_loc3_ != _loc2_)
            {
               swapChildrenAt(_loc5_,getChildIndex(_loc2_));
            }
            _loc5_++;
         }
      }
      
      public function updateSpiritInfo(param1:SpiritData, param2:String) : void
      {
         if(param1 == null)
         {
            return;
         }
         var _loc3_:SpiritRole = getChildByName(param1.uid.toString()) as SpiritRole;
         _loc3_ && _loc3_.updateSpiritData(param1,param2);
      }
      
      public function updateSpiritState(param1:String, param2:Boolean, param3:Boolean = false) : void
      {
         var _loc4_:SpiritRole = getChildByName(param1) as SpiritRole;
         (_loc4_) && _loc4_.updateSpiritState(param2,param3);
      }
      
      private function getSpiritRoleByUid(param1:String) : SpiritRole
      {
         return getChildByName(param1) as SpiritRole;
      }
      
      private function moveSpirit(param1:SpiritRole) : void
      {
         var _loc2_:int = Math.floor(Math.random() * 3) + 3;
         var _loc3_:int = Math.floor(Math.random() * 8);
         var _loc4_:int = int(this.rotations[_loc3_]);
         param1.moveStep(_loc2_,_loc4_,this.moveOver);
         ++this.move;
         addEventListener(Event.ENTER_FRAME,this.changeFrameHandler);
      }
      
      private function isTouchBorder(param1:Number, param2:Number, param3:int) : Boolean
      {
         return param1 - param3 <= 0 || param1 + param3 >= this.stgW || param2 - param3 <= 0 || param2 + param3 >= this.stgH;
      }
      
      private function moveOver(param1:SpiritRole) : void
      {
         param1.updateSpiritAction(0);
         --this.move;
         if(this.move <= 0)
         {
            removeEventListener(Event.ENTER_FRAME,this.changeFrameHandler);
         }
         var _loc2_:int = Math.floor(Math.random() * 16) + 15;
         TweenLite.to(param1,_loc2_,{
            "onComplete":this.moveSpirit,
            "onCompleteParams":[param1]
         });
      }
      
      private function createSpiritRole(param1:SpiritData, param2:String) : SpiritRole
      {
         var _loc3_:SpiritRole = new SpiritRole(param1,param2);
         addChild(_loc3_);
         this.spiritMcList.push(_loc3_);
         this.setPosition(_loc3_);
         _loc3_.addEventListener(MouseEvent.CLICK,this.selectSpiritHandler);
         return _loc3_;
      }
      
      private function selectSpiritHandler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         this.selectSpiritRole(param1.currentTarget as SpiritRole);
         dispatchEvent(new DataEvent(DataEvent.DATA,false,false,this.selectSpirit.name));
      }
      
      private function selectSpiritRole(param1:SpiritRole) : void
      {
         if(Boolean(this.selectSpirit) && this.selectSpirit != param1)
         {
            this.moveSpirit(this.selectSpirit);
            this.selectSpirit.selected = false;
         }
         this.selectSpirit = param1;
         this.selectSpirit.selected = true;
         this.selectSpirit.updateSpiritAction(0);
         TweenLite.killTweensOf(this.selectSpirit);
      }
      
      private function updateSelectSpirit(param1:SpiritRole) : void
      {
         this.selectedMC = this.selectedMC || AssetManager.getMc("YellowArrowEffects");
         this.selectedMC.parent && this.selectedMC.parent.removeChild(this.selectedMC);
         this.selectedMC.x = param1.x;
         this.selectedMC.y = param1.y;
         addChild(this.selectedMC);
      }
      
      private function setPosition(param1:DisplayObject) : void
      {
         var i:int;
         var testMC:DisplayObject = null;
         var mc:DisplayObject = param1;
         var curX:Number = Math.floor(Math.random() * (SpiritRole.curW - SpiritRole.curX - mc.width)) + SpiritRole.curX;
         var curY:Number = Math.floor(Math.random() * (SpiritRole.curH - SpiritRole.curY - mc.height)) + SpiritRole.curY;
         var len:int = int(this.spiritIdList.length);
         mc.x = curX;
         mc.y = curY;
         i = 0;
         while(i < len)
         {
            testMC = getChildByName(this.spiritIdList[i]);
            if(!testMC)
            {
               break;
            }
            if(mc.hitTestObject(testMC))
            {
               try
               {
                  this.setPosition(mc);
               }
               catch(e:Error)
               {
                  break;
               }
               return;
            }
            i++;
         }
         this.spiritIdList.push(mc.name);
      }
      
      public function setSelectSpirit(param1:String) : void
      {
         var _loc2_:SpiritRole = this.getSpiritRoleByUid(param1) as SpiritRole;
         if(!_loc2_)
         {
            return;
         }
         this.selectSpiritRole(_loc2_);
      }
      
      override public function dispose() : void
      {
         this.spiritMcList = null;
         removeEventListener(Event.ENTER_FRAME,this.changeFrameHandler);
         super.dispose();
      }
   }
}

