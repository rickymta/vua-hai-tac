package game.modules.groupwar.waroperation.model
{
   import flash.utils.Dictionary;
   import game.modules.groupwar.waroperation.model.vo.FightVO;
   import game.modules.groupwar.waroperation.model.vo.NoteVO;
   import game.modules.groupwar.waroperation.model.vo.TextureNameVO;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class DataProxy extends Proxy implements IProxy
   {
      
      public static const NAME:String = "game.modules.groupwar.waroperation.model.DataProxy";
      
      private var _fightVO:FightVO;
      
      private var _textureNameVO:TextureNameVO;
      
      private var _noteVO:NoteVO;
      
      public function DataProxy()
      {
         super(NAME);
      }
      
      override public function onRegister() : void
      {
         this._fightVO = new FightVO();
         this._fightVO.outCD = new Vector.<Number>(2,true);
         this._fightVO.startCD = new Vector.<Number>(2,true);
      }
      
      public function setPaths(param1:Dictionary) : void
      {
         var _loc2_:Object = null;
         for(_loc2_ in param1)
         {
            this._fightVO.paths[_loc2_] = param1[_loc2_];
         }
      }
      
      public function setTransferWalk() : void
      {
         var _loc1_:int = this._fightVO.roadsNum * 2;
         this._fightVO.transferWalk = new Vector.<Boolean>(_loc1_,true);
         var _loc2_:* = int(_loc1_ - 1);
         while(_loc2_ > -1)
         {
            this._fightVO.transferWalk[_loc2_] = true;
            _loc2_--;
         }
      }
      
      public function winStreakNameColor(param1:int) : Object
      {
         var _loc2_:Object = 16777215;
         var _loc3_:Array = [43263,16711680,16515327];
         var _loc4_:* = 2;
         while(_loc4_ > -1)
         {
            if(param1 >= this._fightVO.winStreakNameColorTransform[_loc4_])
            {
               _loc2_ = _loc3_[_loc4_];
               break;
            }
            _loc4_--;
         }
         return _loc2_;
      }
      
      public function setNowPortalsState(param1:String) : void
      {
         if(this._fightVO.auto)
         {
            this._fightVO.oldPortalsState = param1;
         }
         else
         {
            this._fightVO.nowPortalsState = param1;
         }
      }
      
      public function get fightVO() : FightVO
      {
         return this._fightVO;
      }
      
      public function get textureNameVO() : TextureNameVO
      {
         return this._textureNameVO;
      }
      
      public function set textureNameVO(param1:TextureNameVO) : void
      {
         this._textureNameVO = param1;
      }
      
      public function get noteVO() : NoteVO
      {
         return this._noteVO;
      }
      
      public function set noteVO(param1:NoteVO) : void
      {
         this._noteVO = param1;
      }
   }
}

