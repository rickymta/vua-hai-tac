package pet.mvc.view.petInfo
{
   import com.greensock.TweenLite;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   import game.data.pet.PetData;
   import game.manager.AssetManager;
   import game.modules.guide.manager.GuideManager;
   import game.modules.guide.step.Step;
   import mmo.ui.control.UISprite;
   
   public class PetMoveScience extends UISprite
   {
      
      private var stgW:int = 850;
      
      private var stgH:int = 510;
      
      private var selectPet:PetRole;
      
      private var rotations:Array = [0,45,90,135,180,225,270,315];
      
      private var pets:Array = [];
      
      internal var move:int;
      
      private var roles:Array;
      
      private var selectedMC:MovieClip;
      
      private var preRole:int;
      
      private var index:int;
      
      public function PetMoveScience()
      {
         super();
      }
      
      public function setData(param1:Dictionary, param2:int) : void
      {
         var _loc4_:String = null;
         var _loc5_:PetRole = null;
         this.roles = [];
         this.clearAllChild(this);
         var _loc3_:int = 0;
         for(_loc4_ in param1)
         {
            _loc5_ = this.createPetRole(param1[_loc4_],param2);
            this.moveOver(_loc5_);
            if(Boolean(GuideManager.getInstance().isGuide(Step.PETTRAIN)) && _loc3_ == 0)
            {
               _loc5_.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
               _loc3_++;
            }
         }
      }
      
      public function clearAll() : void
      {
         this.roles = [];
         this.selectPet = null;
         this.clearAllChild(this);
      }
      
      public function delPet(param1:int) : void
      {
         if(Boolean(this.selectPet) && this.selectPet.name == param1.toString())
         {
            this.selectPet = null;
         }
         var _loc2_:PetRole = getChildByName(param1.toString()) as PetRole;
         if(!_loc2_)
         {
            return;
         }
         this.pets.splice(this.pets.indexOf(_loc2_),1);
         _loc2_ && _loc2_.dispose();
         _loc2_ && _loc2_.parent && _loc2_.parent.removeChild(_loc2_);
         _loc2_ = null;
      }
      
      public function addPet(param1:PetData, param2:int) : void
      {
         var _loc3_:PetRole = this.createPetRole(param1,param2);
         this.movePet(_loc3_);
      }
      
      private function changeFrameHandler(param1:Event) : void
      {
         this.pets.sortOn("y");
         var _loc2_:PetRole = null;
         var _loc3_:PetRole = null;
         var _loc4_:int = int(this.pets.length);
         var _loc5_:uint = 0;
         while(_loc5_ < _loc4_)
         {
            _loc2_ = this.pets[_loc5_];
            _loc3_ = getChildAt(_loc5_) as PetRole;
            if(_loc3_ != _loc2_)
            {
               swapChildrenAt(_loc5_,getChildIndex(_loc2_));
            }
            _loc5_++;
         }
      }
      
      public function updatePet(param1:PetData) : void
      {
         var _loc2_:PetRole = getChildByName(param1.id.toString()) as PetRole;
         _loc2_.updatePetBody(int(param1.action_tempID));
         this.updatePetInfo(param1);
      }
      
      public function updatePetInfo(param1:PetData) : void
      {
         if(param1 == null)
         {
            return;
         }
         var _loc2_:PetRole = getChildByName(param1.id.toString()) as PetRole;
         _loc2_ && _loc2_.updatePetLvAndName(param1);
      }
      
      public function updatePetState(param1:int, param2:Boolean, param3:Boolean) : void
      {
         var _loc4_:PetRole = getChildByName(param1.toString()) as PetRole;
         (_loc4_) && _loc4_.updatePetState(param2,param3);
      }
      
      public function getPetRoleByID(param1:int) : PetRole
      {
         return getChildByName(param1.toString()) as PetRole;
      }
      
      private function movePet(param1:PetRole) : void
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
      
      private function moveOver(param1:PetRole) : void
      {
         param1.updatePetAction(0);
         --this.move;
         if(this.move <= 0)
         {
            removeEventListener(Event.ENTER_FRAME,this.changeFrameHandler);
         }
         var _loc2_:int = Math.floor(Math.random() * 16) + 15;
         TweenLite.to(param1,_loc2_,{
            "onComplete":this.movePet,
            "onCompleteParams":[param1]
         });
      }
      
      private function createPetRole(param1:PetData, param2:int) : PetRole
      {
         var _loc3_:PetRole = new PetRole(param1,param2);
         addChild(_loc3_);
         this.pets.push(_loc3_);
         this.setPosition(_loc3_);
         _loc3_.addEventListener(MouseEvent.CLICK,this.selectPetHandler);
         return _loc3_;
      }
      
      private function selectPetHandler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         if(Boolean(this.selectPet) && this.selectPet != param1.currentTarget)
         {
            this.movePet(this.selectPet);
            this.selectPet.selected = false;
         }
         this.selectPet = param1.currentTarget as PetRole;
         this.selectPet.selected = true;
         this.selectPet.updatePetAction(0);
         TweenLite.killTweensOf(this.selectPet);
         dispatchEvent(new DataEvent(DataEvent.DATA,false,false,this.selectPet.name));
      }
      
      private function UpdateSelectPet(param1:PetRole) : void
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
         var curX:Number = Math.floor(Math.random() * (PetRole.curW - PetRole.curX - mc.width)) + PetRole.curX;
         var curY:Number = Math.floor(Math.random() * (PetRole.curH - PetRole.curY - mc.height)) + PetRole.curY;
         var len:int = int(this.roles.length);
         mc.x = curX;
         mc.y = curY;
         i = 0;
         while(i < len)
         {
            testMC = getChildByName(this.roles[i]);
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
         this.roles.push(mc.name);
      }
      
      override public function dispose() : void
      {
         this.pets = null;
         removeEventListener(Event.ENTER_FRAME,this.changeFrameHandler);
         super.dispose();
      }
   }
}

