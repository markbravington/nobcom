# This is package nobcom 

".onLoad" <-
function( libname, pkgname){
## Turn off the byte compiler--- unless envar says not to
  if( nzchar( Sys.getenv( 'R_IGNORE_NOBCOM'))){
    packageStartupMessage( 
        'Leaving byte-compiler alone cos R_IGNORE_NOBCOM is set'
      )
return()
  }
  
  turn_off_byte_compiler <- function( ...) {
      # cat( 'TURNING OFF THE ACCURSED BYTE-COMPILER, OR TRYING TO...\n')
      compiler:::enableJIT( 0)
      compiler:::compilePKGS( FALSE)
      # scatn( 'Success? %i', compiler:::enableJIT(-1))
    }
  environment( turn_off_byte_compiler) <- .GlobalEnv # avoid keeping exec-env of .First

  if( 'compiler' %in% loadedNamespaces()) {
    # cat( 'BYTE-COMPILER WAS ALREADY LOADED\n')
    turn_off_byte_compiler()
  } else {
    setHook( packageEvent( 'compiler', 'onLoad'), action='append',
        value=turn_off_byte_compiler)
  }
  # I would have thought the setHook above would kill the compiler, but it doesn't seem to do so properly...
  Sys.setenv( R_COMPILE_PKGS = '0')
  Sys.setenv( R_ENABLE_JIT = '0')
}

